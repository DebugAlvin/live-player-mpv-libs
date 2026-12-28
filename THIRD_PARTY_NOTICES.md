# 第三方组件与许可证

本仓库的二进制由下列开源组件构成。除“裁剪 FFmpeg 的组件清单、合并成动态库、去除调试符号、调整头文件位置”外，本仓库没有修改组件源码；上游构建时使用的补丁在上游构建仓库里。

- 整体按 **LGPL 3** 分发：FFmpeg 以 `--enable-version3` 构建，未启用 `--enable-gpl` 与 `--enable-nonfree`；mpv 以 `-Dgpl=false` 构建。
- `licenses/GPLv3.txt` 是 LGPL 3 要求一并附上的文本（LGPL 3 是对 GPL 3 的补充），不表示使用了 GPL 组件。
- 版本取自上游在对应标签下的构建脚本。许可证原文在 `licenses/` 与 `licenses/third_party/`。

## iOS：`Mpv.xcframework`

上游构建仓库：[mpvkit/MPVKit 1.1.1](https://github.com/mpvkit/MPVKit/tree/1.1.1)（提交 `a92e5605ec66108cb9d11ec8e5d9165feba0b255`），只取名称不带 `-GPL` 的组件，不含 Libsmbclient 与 Libluajit。每个静态库的下载地址和校验值见 `build_ios/MPVKit-1.1.1-Package.swift`。

| 组件 | 版本 | 许可证 | 源码 | 构建脚本与补丁 |
|---|---|---|---|---|
| mpv | 0.42.0 | LGPL 2.1+ | [mpv v0.42.0](https://github.com/mpv-player/mpv/tree/v0.42.0) | [MPVKit](https://github.com/mpvkit/MPVKit/tree/1.1.1/Sources/BuildScripts) |
| FFmpeg | 9.1 | LGPL 3+ | [FFmpeg n9.1](https://github.com/FFmpeg/FFmpeg/tree/n9.1) | 同上 |
| GnuTLS（含 libtasn1、libunistring） | 3.8.11 | LGPL 2.1+；libunistring 为 LGPL 3+ 或 GPL 2+ | [gnutls 3.8.11](https://github.com/gnutls/gnutls/tree/3.8.11) | [gnutls-build](https://github.com/mpvkit/gnutls-build/tree/3.8.11) |
| Nettle / Hogweed | 3.10 | LGPL 3+ 或 GPL 2+，此处取 LGPL 3+ | [nettle](https://git.lysator.liu.se/nettle/nettle/-/tree/nettle_3.10_release_20240616) | 同上 |
| GMP | 6.2.1 | LGPL 3+ 或 GPL 2+，此处取 LGPL 3+ | [GMP v6.2.1](https://github.com/alisw/GMP/tree/v6.2.1) | 同上 |
| libplacebo | 7.387.0 | LGPL 2.1+ | [libplacebo v7.387.0](https://github.com/haasn/libplacebo/tree/v7.387.0) | [libplacebo-build](https://github.com/mpvkit/libplacebo-build/tree/7.387.0) |
| FriBidi | 1.0.16 | LGPL 2.1+ | [fribidi v1.0.16](https://github.com/fribidi/fribidi/tree/v1.0.16) | [libass-build](https://github.com/mpvkit/libass-build/tree/0.17.5) |
| libass | 0.17.5 | ISC | [libass 0.17.5](https://github.com/libass/libass/tree/0.17.5) | 同上 |
| FreeType | 2.14.3 | FTL 或 GPL 2，此处取 FTL | [freetype VER-2-14-3](https://github.com/freetype/freetype/tree/VER-2-14-3) | 同上 |
| HarfBuzz | 14.2.0 | Old MIT | [harfbuzz 14.2.0](https://github.com/harfbuzz/harfbuzz/tree/14.2.0) | 同上 |
| libunibreak | 6.1 | zlib | [libunibreak_6_1](https://github.com/adah1972/libunibreak/tree/libunibreak_6_1) | 同上 |

说明：

- mpv、FFmpeg 等静态库仍是上游编译的原版。FFmpeg 的 6 个登记文件用官方 9.1 源码（未修改）重新编译，只缩短组件清单，见 `build_ios/trim/`。
- `build_ios/trim/stubs.c` 是本仓库自己写的空实现，代替 MoltenVK、shaderc、libbluray、uchardet、libdovi、Little CMS。这些组件以及 OpenSSL、dav1d、uavs3d 不在当前 iOS 库里。
- 提交 `8b84d14` 及更早的 iOS 库包含上述组件，它们的版本与许可证见该提交中的本文件；原文仍保留在 `licenses/third_party/`。

## 安卓：`default-*.jar`

上游构建仓库：[libmpv-android-video-build 20260906](https://github.com/My-Responsitories/libmpv-android-video-build/tree/20260906)（提交 `8e50ecc027cd2443a3ef9b1a87991d37f1acdc41`）的 `default` 版本，文件未改动。补丁与构建脚本都在该仓库的 `buildscripts/`。

| 组件 | 版本 | 许可证 | 源码 |
|---|---|---|---|
| mpv | 0.41.0 | LGPL 2.1+ | [mpv v0.41.0](https://github.com/mpv-player/mpv/tree/v0.41.0) |
| FFmpeg | 9.0.1 | LGPL 3+ | [FFmpeg n9.0.1](https://github.com/FFmpeg/FFmpeg/tree/n9.0.1) |
| libplacebo | 7.360.1 | LGPL 2.1+ | [libplacebo v7.360.1](https://code.videolan.org/videolan/libplacebo/-/tree/v7.360.1) |
| FriBidi | 1.0.16 | LGPL 2.1+ | [fribidi v1.0.16](https://github.com/fribidi/fribidi/tree/v1.0.16) |
| Mbed TLS | 3.6.5 | Apache 2.0 或 GPL 2+，此处取 Apache 2.0 | [mbedtls v3.6.5](https://github.com/Mbed-TLS/mbedtls/tree/v3.6.5) |
| libass | 0.17.5 | ISC | [libass 0.17.5](https://github.com/libass/libass/tree/0.17.5) |
| FreeType | 2.14.3 | FTL 或 GPL 2，此处取 FTL | [freetype VER-2-14-3](https://github.com/freetype/freetype/tree/VER-2-14-3) |
| HarfBuzz | 14.3.1 | Old MIT | [harfbuzz 14.3.1](https://github.com/harfbuzz/harfbuzz/tree/14.3.1) |
| dav1d | 1.5.4 | BSD 2-Clause | [dav1d 1.5.4](https://code.videolan.org/videolan/dav1d/-/tree/1.5.4) |
| libwebp | 1.6.0 | BSD 3-Clause | [libwebp v1.6.0](https://github.com/webmproject/libwebp/tree/v1.6.0) |
| zlib | 1.3.0.1（NDK 29.0.14206865 自带） | zlib | [zlib](https://github.com/madler/zlib) |
| media-kit-android-helper | 上游未固定版本 | MIT | [media-kit-android-helper](https://github.com/media-kit/media-kit-android-helper) |
| media_kit_native_event_loop | 上游未固定版本 | MIT | [media-kit](https://github.com/My-Responsitories/media-kit/tree/native) |

## 包装代码

`media_kit_libs_ios_video`、`media_kit_libs_android_video` 来自 [media_kit](https://github.com/media-kit/media-kit)，MIT，原文见各目录的 `LICENSE`。

## 致谢声明

- Portions of this software are copyright © The FreeType Project (https://freetype.org). All rights reserved.
- This software is based in part on the work of the Independent JPEG Group.
