#!/bin/zsh
# 把 MPVKit 静态库合并为 media_kit 需要的 Mpv.xcframework，只保留 trim/keep.txt 列出的 FFmpeg 组件。
# 用法：link.sh <工作目录> <输出目录>   工作目录由 download.py 生成（x/ 静态库，src/ FFmpeg 源码）
set -e
HERE=${0:A:h}; WORK=${1:?工作目录}; WORK=${WORK:A}; OUT=${2:?输出目录}
[[ -e $OUT ]] && { echo "目录已存在"; exit 1; }; mkdir -p $OUT; OUT=${OUT:A}
FF=$WORK/src/ffmpeg-9.1
LIBS=(Libmpv Libavcodec Libavdevice Libavfilter Libavformat Libavutil Libswresample Libswscale Libplacebo
  Libass Libfreetype Libfribidi Libharfbuzz Libunibreak gnutls nettle hogweed gmp)
python3 -I $HERE/trim/registry.py $HERE/trim/keep.txt $FF $OUT/lists

find_lib() { # 名称 切片
  local l=($WORK/x/$1/$1.xcframework/$2/$1.framework/$1(N) $WORK/x/$1/*.xcframework/$2/*.a(N) $WORK/x/$1/*.xcframework/$2/*.framework/*(N.^/))
  l=(${l:#*.plist}); [[ -n $l[1] ]] || { echo "缺 $1 $2" >&2; exit 1; }; echo $l[1]
}
one() { # sdk 编译参数 切片 输出名
  local cc=(xcrun --sdk $1 clang ${=2} -isysroot $(xcrun --sdk $1 --show-sdk-path)) args=() objs=() n f o=$OUT/$4/obj
  mkdir -p $o
  for n in $LIBS; do args+=($(find_lib $n $3)); done
  # config.h、avconfig.h 用编译静态库时的那份，保证结构与静态库一致。
  mkdir -p $o/inc/libavutil
  cp $WORK/x/Libavcodec/Libavcodec.xcframework/$3/Libavcodec.framework/Headers/config.h $o/inc/
  cp $WORK/x/Libavutil/Libavutil.xcframework/$3/Libavutil.framework/Headers/avconfig.h $o/inc/libavutil/
  for f in libavcodec/{allcodecs,parsers,bitstream_filters} libavformat/{allformats,protocols} libavfilter/allfilters; do
    $cc -Os -std=c17 -Wno-parentheses -DHAVE_AV_CONFIG_H -I$OUT/lists -I$o/inc -I$FF -I$FF/${f:h} -c $FF/$f.c -o $o/${f:t}.o; objs+=($o/${f:t}.o)
  done
  $cc -Os -c $HERE/trim/stubs.c -o $o/stubs.o; objs+=($o/stubs.o)
  local d=$OUT/$4/Mpv.framework; mkdir -p $d/Headers
  xcrun --sdk $1 clang++ -dynamiclib ${=2} -isysroot $(xcrun --sdk $1 --show-sdk-path) \
    -o $d/Mpv -install_name @rpath/Mpv.framework/Mpv -Wl,-dead_strip -Wl,-exported_symbol,_mpv_\* -Wl,-map,$OUT/$4/map.txt \
    $objs -Wl,-force_load,$args[1] ${args[2,-1]} \
    -framework AVFoundation -framework CoreAudio -framework AudioToolbox -framework CoreVideo -framework CoreFoundation -framework CoreMedia \
    -framework Metal -framework VideoToolbox -framework QuartzCore -framework IOSurface -framework UIKit -framework Foundation -framework Security \
    -framework OpenGLES -framework CoreText -framework CoreGraphics \
    -lbz2 -liconv -lexpat -lresolv -lxml2 -lz -Wl,-w
  strip -S -x $d/Mpv
  cp $WORK/x/Libmpv/Libmpv.xcframework/$3/Libmpv.framework/Headers/mpv/*.h $d/Headers/
  cat > $d/Info.plist <<P
<?xml version="1.0" encoding="UTF-8"?><!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd"><plist version="1.0"><dict><key>CFBundleExecutable</key><string>Mpv</string><key>CFBundleIdentifier</key><string>com.playertrial.Mpv</string><key>CFBundleName</key><string>Mpv</string><key>CFBundlePackageType</key><string>FMWK</string><key>CFBundleShortVersionString</key><string>0.42.0</string><key>CFBundleVersion</key><string>1</string><key>MinimumOSVersion</key><string>15.0</string></dict></plist>
P
  echo "$4 $(lipo -archs $d/Mpv) 未压缩 $(stat -f%z $d/Mpv) 压缩 $(zip -9 -q - $d/Mpv | wc -c | tr -d ' ')"
}
one iphonesimulator "-arch arm64 -arch x86_64 -mios-simulator-version-min=15.0" ios-arm64_x86_64-simulator sim
one iphoneos "-arch arm64 -miphoneos-version-min=15.0" ios-arm64 ios
xcodebuild -create-xcframework -framework $OUT/sim/Mpv.framework -framework $OUT/ios/Mpv.framework -output $OUT/Mpv.xcframework | tail -1
