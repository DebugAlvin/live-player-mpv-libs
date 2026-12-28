# live-player-mpv-libs

直播播放器 mpv 内核（`packages/jh_live_player_flv`）使用的预编译库。替换 media_kit 自带的库，因为自带的 FFmpeg 6.0 不能播放 H.265 的 FLV。

| 目录 | 内容 | 来源 | 许可证 |
|---|---|---|---|
| `media_kit_libs_ios_video` | `Mpv.xcframework`：arm64 真机、arm64 + x86_64 模拟器；mpv 0.42.0、FFmpeg 9.1 | [MPVKit 1.1.1](https://github.com/mpvkit/MPVKit/releases/tag/1.1.1) 的非 GPL 组件，裁掉用不到的部分后合并成一个动态库 | LGPL 3 |
| `media_kit_libs_android_video` | arm64-v8a、armeabi-v7a、x86_64；mpv 0.41、FFmpeg 9.0.1 | [libmpv-android-video-build 20260906](https://github.com/My-Responsitories/libmpv-android-video-build/releases/tag/20260906)，未改动 | LGPL 3 |
| `build_ios` | iOS 库的下载与合并脚本 | 本仓库 | — |

包装代码来自 [media_kit](https://github.com/media-kit/media-kit)（MIT）。许可证原文见各目录与 `licenses/`。

## 许可证与源码

- 二进制整体按 LGPL 3 分发，构建时未启用 GPL 选项。各组件的版本、许可证、源码地址与上游构建脚本见 [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)。
- 源码从清单中列出的上游仓库按对应版本获取；iOS 库的合并步骤见下文“重新生成 iOS 库”。替换其中的组件后可用同样的步骤重新链接。
- 使用本仓库二进制的 App 需要自行附上许可证说明与源码获取方式。

## 使用

```yaml
dependency_overrides:
  media_kit_libs_ios_video:
    git: {url: <本仓库>, ref: <提交号>, path: media_kit_libs_ios_video}
  media_kit_libs_android_video:
    git: {url: <本仓库>, ref: <提交号>, path: media_kit_libs_android_video}
```

固定写提交号，不写分支名。换库后必须清理一次构建缓存（`flutter clean`），否则 Xcode 会继续使用旧库。

## 重新生成 iOS 库

```bash
python3 -I build_ios/download.py build_ios/MPVKit-1.1.1-Package.swift <工作目录>
zsh build_ios/link.sh <工作目录> <输出目录>
```

用 `<输出目录>/Mpv.xcframework` 替换 `media_kit_libs_ios_video/ios/Frameworks/Mpv.xcframework`。只需要 Xcode 和 Python 3。下载的文件都核对 SHA-256。

### iOS 库裁掉了什么

mpv 与 FFmpeg 的代码没有重新编译，仍是 MPVKit 的原版；只重新编译 FFmpeg 的 6 个登记文件（源码未改，清单由 `build_ios/trim/keep.txt` 生成），没登记的组件由链接器删除。

| | 保留 |
|---|---|
| 解码 | H.264、H.265、AAC、MP3（含 VideoToolbox 硬解） |
| 格式 | FLV、HLS、MP4 / MOV、MPEG-TS，以及上述编码的裸流 |
| 协议 | http(s)、rtmp、rtmps、rtmpt(s)、file、data |

- **其他编码（VP9、AV1、Opus 等）不能播放。** 实测 FLV 里的 Opus 没有声音但画面正常，VP9 有声音没有画面，都不崩溃。恢复方法见 `keep.txt` 开头；AV1 还要在 `link.sh` 的 `LIBS` 加回 `Libdav1d`。
- MoltenVK、shaderc、libbluray、uchardet、lcms2、libdovi 换成了空实现（`build_ios/trim/stubs.c`），不能使用 Vulkan 输出、蓝光、ICC 色彩配置和杜比视界。
- 只导出 `mpv_*` 函数，不再导出 `av_*`。

组件与许可证见 [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)。

### 切回裁剪前的 iOS 库

把引用的提交号改回 `d1ae18ad55f76b56d47d812d836c79f0e7ac3957`，再执行 `flutter clean`。不要改写本仓库历史，否则旧提交会失效。

## 上线前必须处理

- **https 证书校验：** iOS 库默认不校验（MPVKit 的补丁）。使用方必须设置 `tls-verify=yes` 和 `tls-ca-file`；设置后不可信的证书会被拒绝。
- **LGPL：** 需随 App 提供许可证说明与对应源码获取方式，并确认与 App Store 条款的关系。
- 安卓库尚未在真机上验证。

## 安卓文件校验值（SHA-256）

- arm64-v8a：`98df6410375cc7a4be7e6eff56f9ccd88fa52678973cc23bcf7e934ab8c8682d`
- armeabi-v7a：`75ba2199848cd6224817320ddfabb7d7ea48fb4cfb1721b0090043d5a8a38602`
- x86_64：`1caa6198de22808bd7f10fcff2923f5eb174cc42ef24569aeafb98c6597457a4`
