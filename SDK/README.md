# SDK（iOS 预编译产物 · 静态产品线）

> 本目录为**静态产品线**（tag `3.18.x-static`）的预编译产物，CocoaPods 通过仓库根的 `*.podspec` 引用本目录。TCRSDK/TCRVkey 为静态 XCFramework（不 Embed），TWEBRTC 当前仍为动态 Framework（需 Embed & Sign）。接入方式见 [Doc/静态库接入指南.md](../Doc/静态库接入指南.md)。  
> 上级导航：[仓库根 README](../README.md)

## 产物清单

| 产物                       | 说明                                                        |
| ------------------------- | --------------------------------------------------------- |
| `TCRSDK.xcframework`      | **云渲染主 SDK（静态）**：会话连接、串流渲染、音视频、云手机实例、监控上报。`pod 'TCRSDK'` 自动集成 |
| `TWEBRTC.framework`       | 底层 WebRTC 库（动态），TCRSDK 的依赖，由 podspec 自动带入，**无需单独接入**     |
| `TCRVkey.xcframework`     | 虚拟按键 SDK（静态，可选），`pod 'TCRVKey'`；配套资源在 `../Resources/tcgvkey.bundle` |
| `TCRPROXYSDK.xcframework` | 代理 SDK（可选，未静态化），接入方式见 [Doc/代理SDK接入指南.md](../Doc/代理SDK接入指南.md) |
| `TCGARKit.framework`      | AR 相关组件（可选，未静态化）                                          |

## 注意事项

- **仅包含 arm64 真机架构**：静态 XCFramework 仅 ios-arm64 切片，TWEBRTC.framework 无模拟器切片，App 需在真机上运行与调试，不支持模拟器。
- 隐私清单 `../PrivacyInfo.xcprivacy` 由 podspec 作为资源带入 App。
- SDK 与 Demo 最低支持 iOS 15.0。
- 最新版本与变更见 [Doc/历史版本.md](../Doc/历史版本.md)。
