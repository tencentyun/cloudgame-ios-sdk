# SDK（iOS 预编译 Framework）

> SDK 以预编译 Framework 形式提供，CocoaPods 通过仓库根的 `*.podspec` 引用本目录。通常只需依赖 TCRSDK（及其可选组件），无需手动集成其余 Framework。  
> 上级导航：[仓库根 README](../README.md)

## Framework 清单

| Framework                 | 说明                                                        |
| ------------------------- | --------------------------------------------------------- |
| `TCRSDK.framework`        | **云渲染主 SDK**：会话连接、串流渲染、音视频、云手机实例、监控上报。`pod 'TCRSDK'` 自动集成 |
| `TWEBRTC.framework`       | 底层 WebRTC 库，TCRSDK 的依赖，由 podspec 自动带入，**无需单独接入**          |
| `TCRVkey.framework`       | 虚拟按键 SDK（可选，资源含 tcgvkey.bundle），`pod 'TCRVKey'`           |
| `TCRPROXYSDK.xcframework` | 代理 SDK（可选），接入方式见 [Doc/代理SDK接入指南.md](../Doc/代理SDK接入指南.md)  |
| `TCGARKit.framework`      | AR 相关组件（可选）                                               |

## 注意事项

- **仅包含 arm64 真机架构**：TWEBRTC.framework 无模拟器切片，App 需在真机上运行与调试。
- SDK 与 Demo 最低支持 iOS 15.0。
- 最新版本与变更见 [Doc/历史版本.md](../Doc/历史版本.md)。
