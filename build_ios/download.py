import re,hashlib,subprocess,sys,pathlib,concurrent.futures as cf
s=open(sys.argv[1]).read(); out=pathlib.Path(sys.argv[2]); (out/'zip').mkdir(parents=True,exist_ok=True); (out/'x').mkdir(exist_ok=True)
t=re.findall(r'\.binaryTarget\(\s*name:\s*"([^"]+)",\s*url:\s*"([^"]+)",\s*checksum:\s*"([0-9a-f]{64})"',s)
LIBS=re.search(r'^LIBS=\((.*?)\)',(pathlib.Path(__file__).parent/'link.sh').read_text(),re.M|re.S)[1].split()
t=[x for x in t if x[0] in LIBS]
if len(t)!=len(LIBS): sys.exit(f'清单里缺：{set(LIBS)-{x[0] for x in t}}')
def get(x):
    n,u,c=x; f=out/'zip'/(n+'.zip')
    if not u.startswith('https://github.com/mpvkit/'): return n,'来源不是 mpvkit：'+u
    if not (f.exists() and hashlib.sha256(f.read_bytes()).hexdigest()==c):
        r=subprocess.run(['curl','-fsSL','--retry','3','--max-time','500','-o',str(f),u])
        if r.returncode: return n,f'下载失败 {r.returncode}'
    if hashlib.sha256(f.read_bytes()).hexdigest()!=c: return n,'校验不符'
    d=out/'x'/n
    if not d.exists():
        d.mkdir(); subprocess.run(['ditto','-x','-k',str(f),str(d)],check=True)
    return n,f'ok {f.stat().st_size/1048576:.1f}MB'
with cf.ThreadPoolExecutor(6) as p:
    r=list(p.map(get,t))
for n,m in r: print(n,m)
bad=sum(not m.startswith('ok') for _,m in r); print(len(t),'个，失败',bad)
if bad: sys.exit(1)

# FFmpeg 源码：只用来重新编译 6 个登记文件，见 trim/。
F='ffmpeg-9.1.tar.xz'; SHA='1a4d394ae63d190a526cd052eb4415c156b5c5e2df37efab41a7de0b8fde2433'
f=out/'zip'/F; (out/'src').mkdir(exist_ok=True)
if not (f.exists() and hashlib.sha256(f.read_bytes()).hexdigest()==SHA):
    subprocess.run(['curl','-fsSL','--retry','3','--max-time','500','-o',str(f),'https://ffmpeg.org/releases/'+F],check=True)
if hashlib.sha256(f.read_bytes()).hexdigest()!=SHA: sys.exit('FFmpeg 源码校验不符')
if not (out/'src/ffmpeg-9.1').exists(): subprocess.run(['tar','-xJf',str(f),'-C',str(out/'src')],check=True)
print('FFmpeg 源码 ok')
