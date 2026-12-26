#!/bin/zsh
# 把 MPVKit 静态库合并为 media_kit 需要的 Mpv.framework 动态库。
set -e
cd "${0:A:h}"; OUT=${1:?输出目录}; [[ -e $OUT ]] && { echo "目录已存在"; exit 1; }; mkdir -p $OUT
one() { # sdk target slice outdir
  local args=() n lib
  for n in x/*(/:t); do
    lib=(x/$n/$n.xcframework/$3/$n.framework/$n(N) x/$n/*.xcframework/$3/*.a(N) x/$n/*.xcframework/$3/*.framework/*(N.^/))
    lib=(${lib:#*.plist}); [[ -n $lib[1] ]] || { echo "缺 $n $3"; exit 1; }
    args+=($lib[1])
  done
  local d=$OUT/$4/Mpv.framework; mkdir -p $d/Headers $d/Modules
  xcrun --sdk $1 clang++ -dynamiclib ${=2} -isysroot $(xcrun --sdk $1 --show-sdk-path) \
    -o $d/Mpv -install_name @rpath/Mpv.framework/Mpv -Wl,-dead_strip -Wl,-exported_symbol,_mpv_\* -Wl,-exported_symbol,_av_\* \
    -Wl,-force_load,x/Libmpv/Libmpv.xcframework/$3/Libmpv.framework/Libmpv $args \
    -framework AVFoundation -framework CoreAudio -framework AudioToolbox -framework CoreVideo -framework CoreFoundation -framework CoreMedia \
    -framework Metal -framework VideoToolbox -framework QuartzCore -framework IOSurface -framework UIKit -framework Foundation -framework Security \
    -framework OpenGLES -framework CoreText -framework CoreGraphics \
    -lbz2 -liconv -lexpat -lresolv -lxml2 -lz -Wl,-w
  cp -R x/Libmpv/Libmpv.xcframework/$3/Libmpv.framework/Headers/. $d/Headers/
  sed 's/framework module [A-Za-z]*/framework module Mpv/' x/Libmpv/Libmpv.xcframework/$3/Libmpv.framework/Modules/module.modulemap > $d/Modules/module.modulemap
  cat > $d/Info.plist <<P
<?xml version="1.0" encoding="UTF-8"?><!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd"><plist version="1.0"><dict><key>CFBundleExecutable</key><string>Mpv</string><key>CFBundleIdentifier</key><string>com.playertrial.Mpv</string><key>CFBundleName</key><string>Mpv</string><key>CFBundlePackageType</key><string>FMWK</string><key>CFBundleShortVersionString</key><string>0.42.0</string><key>CFBundleVersion</key><string>1</string><key>MinimumOSVersion</key><string>15.0</string></dict></plist>
P
  ls -lh $d/Mpv | awk '{print $5}'
}
one iphonesimulator "-arch arm64 -arch x86_64 -mios-simulator-version-min=15.0" ios-arm64_x86_64-simulator sim
one iphoneos "-arch arm64 -miphoneos-version-min=15.0" ios-arm64 ios
xcodebuild -create-xcframework -framework $OUT/sim/Mpv.framework -framework $OUT/ios/Mpv.framework -output $OUT/Mpv.xcframework | tail -1
