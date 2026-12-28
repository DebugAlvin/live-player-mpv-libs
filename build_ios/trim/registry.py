"""按 keep.txt 生成 FFmpeg 的登记表清单（configure 生成的 *_list.c 的缩短版）。

用法：registry.py <keep.txt> <FFmpeg 源码目录> <输出目录>
顺序沿用源码中的声明顺序：同一编码有多个解码器时，排在前面的优先。
"""
import pathlib, re, sys

LISTS = {  # 源文件: [(清单文件, 数组声明, 组件后缀)]
    'libavcodec/allcodecs.c': [('libavcodec/codec_list.c', 'FFCodec * const codec_list', r'decoder|encoder')],
    'libavcodec/parsers.c': [('libavcodec/parser_list.c', 'FFCodecParser * const parser_list', 'parser')],
    'libavcodec/bitstream_filters.c': [('libavcodec/bsf_list.c', 'FFBitStreamFilter * const bitstream_filters', 'bsf')],
    'libavformat/allformats.c': [('libavformat/muxer_list.c', 'FFOutputFormat * const muxer_list', 'muxer'),
                                 ('libavformat/demuxer_list.c', 'FFInputFormat * const demuxer_list', 'demuxer')],
    'libavformat/protocols.c': [('libavformat/protocol_list.c', 'URLProtocol * const url_protocols', 'protocol')],
    'libavfilter/allfilters.c': [('libavfilter/filter_list.c', 'FFFilter * const filter_list', '')],
}

def keep_lists(text):
    result, current = {}, None
    for line in text.splitlines():
        line = line.split('#')[0].strip()
        if line.startswith('['):
            current = result.setdefault(line.strip('[]'), [])
        elif line:
            current.extend(line.split())
    return result

def main(keep_file, source, out):
    keep = keep_lists(pathlib.Path(keep_file).read_text())
    if set(keep) != set(LISTS):
        sys.exit(f'keep.txt 的分组不对：{sorted(set(keep) ^ set(LISTS))}')
    for file, lists in LISTS.items():
        declared = re.findall(r'^extern\s+const\s+\w+\s+ff_(\w+);', (pathlib.Path(source) / file).read_text(), re.M)
        if missing := [n for n in keep[file] if n not in declared]:
            sys.exit(f'{file} 里没有：{missing}')
        for name, array, suffix in lists:
            names = [n for n in declared if n in keep[file] and re.search(f'(^|_)({suffix})$' if suffix else '', n)]
            path = pathlib.Path(out) / name
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(f'static const {array}[] = {{\n' + ''.join(f'    &ff_{n},\n' for n in names) + '    NULL };\n')

main(*sys.argv[1:])
