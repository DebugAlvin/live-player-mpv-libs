# 第三方组件与许可证

本仓库的二进制由下列开源组件构成。除“合并成动态库、去除调试符号、调整头文件位置”外，本仓库没有修改组件源码；上游构建时使用的补丁在上游构建仓库里。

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
| OpenSSL | 3.3.5 | Apache 2.0 | [openssl-3.3.5](https://github.com/openssl/openssl/tree/openssl-3.3.5) | [openssl-build](https://github.com/mpvkit/openssl-build/tree/3.3.5) |
| libbluray（含 libudfread） | 1.4.0 | LGPL 2.1+ | [libbluray 1.4.0](https://code.videolan.org/videolan/libbluray/-/tree/1.4.0) | [libbluray-build](https://github.com/mpvkit/libbluray-build/tree/1.4.0) |
| libplacebo | 7.387.0 | LGPL 2.1+ | [libplacebo v7.387.0](https://github.com/haasn/libplacebo/tree/v7.387.0) | [libplacebo-build](https://github.com/mpvkit/libplacebo-build/tree/7.387.0) |
| uchardet | 0.0.8 | MPL 1.1 / GPL 2+ / LGPL 2.1+，此处取 LGPL 2.1+ | [uchardet v0.0.8](https://gitlab.freedesktop.org/uchardet/uchardet/-/tree/v0.0.8) | [libuchardet-build](https://github.com/mpvkit/libuchardet-build/tree/0.0.8) |
| FriBidi | 1.0.16 | LGPL 2.1+ | [fribidi v1.0.16](https://github.com/fribidi/fribidi/tree/v1.0.16) | [libass-build](https://github.com/mpvkit/libass-build/tree/0.17.5) |
| libass | 0.17.5 | ISC | [libass 0.17.5](https://github.com/libass/libass/tree/0.17.5) | 同上 |
| FreeType | 2.14.3 | FTL 或 GPL 2，此处取 FTL | [freetype VER-2-14-3](https://github.com/freetype/freetype/tree/VER-2-14-3) | 同上 |
| HarfBuzz | 14.2.0 | Old MIT | [harfbuzz 14.2.0](https://github.com/harfbuzz/harfbuzz/tree/14.2.0) | 同上 |
| libunibreak | 6.1 | zlib | [libunibreak_6_1](https://github.com/adah1972/libunibreak/tree/libunibreak_6_1) | 同上 |
| dav1d | 1.5.3 | BSD 2-Clause | [dav1d 1.5.3](https://code.videolan.org/videolan/dav1d/-/tree/1.5.3) | [libdav1d-build](https://github.com/mpvkit/libdav1d-build/tree/1.5.3) |
| uavs3d | 见下方说明 | BSD 3-Clause | [uavs3d](https://github.com/uavs3/uavs3d/tree/0e20d2c291853f196c68922a264bcd8471d75b68) | [libuavs3d-build](https://github.com/mpvkit/libuavs3d-build/tree/1.2.1-fix) |
| libdovi | 3.3.2 | MIT | [libdovi-3.3.2](https://github.com/quietvoid/dovi_tool/tree/libdovi-3.3.2) | [libdovi-build](https://github.com/mpvkit/libdovi-build/tree/3.3.2) |
| Little CMS | 2.17 | MIT | [lcms2.17](https://github.com/mm2/Little-CMS/tree/lcms2.17) | [lcms2-build](https://github.com/mpvkit/lcms2-build/tree/2.17.0) |
| MoltenVK（含 SPIRV-Cross） | 1.4.2 | Apache 2.0 | [MoltenVK v1.4.2](https://github.com/KhronosGroup/MoltenVK/tree/v1.4.2) | [moltenvk-build](https://github.com/mpvkit/moltenvk-build/tree/1.4.2) |
| shaderc（含 glslang、SPIRV-Tools） | 2025.5 | Apache 2.0；glslang 另含 BSD、MIT 等 | [shaderc v2025.5](https://github.com/google/shaderc/tree/v2025.5) | [libshaderc-build](https://github.com/mpvkit/libshaderc-build/tree/2025.5.0) |

说明：

- uavs3d 的上游构建脚本取构建当时的最新主干，没有固定提交。表中链接是按发布时间（2026-07-25）推断的提交。
- libdovi 由 Rust 编译，静态包含 Rust 标准库和若干 crate，清单以 dovi_tool 在该标签下的 `Cargo.toml` 为准，本仓库没有逐个附上它们的许可证。
- glslang 的许可证文件里有一段 GPL 3 文本，对应由 Bison 生成的语法分析代码，附带 Bison 特别例外，允许按其他条款分发。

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
