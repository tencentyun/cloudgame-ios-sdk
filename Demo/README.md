# Demo（示例工程目录）

> 4 个相互独立的 Xcode 示例工程，全部通过 CocoaPods 依赖仓库 `SDK/` 下的 Framework。  
> 上级导航：[仓库根 README](../README.md)

## 工程清单

| 工程                                    | 说明                                |
| ------------------------------------- | --------------------------------- |
| [`simpleDemo/`](simpleDemo/README.md) | 最简接入演示：创建连接、渲染、基本交互               |
| [`TCRDemo/`](TCRDemo/README.md)       | 综合体验 Demo：游戏列表、串流、设置、多端配置（体验码连云端） |
| [`TCAIDemo/`](TCAIDemo/README.md)     | 云手机 Demo：登录、实例列表、实例控制、串流、批量操作     |
| [`vKeyDemo/`](vKeyDemo/README.md)     | 虚拟按键 Demo：加载 `.cfg` 按键布局（含手柄配置）   |
| `TcrDemo.zip`                         | 旧版示例打包（历史归档）                      |

## 快速开始

```bash
cd Demo/<某工程>
pod install
open <工程名>.xcworkspace   # 注意不是 .xcodeproj
```

- 运行需要有效的连接参数（体验码或业务后台下发的 Token / AccessInfo），详见各工程 README。
- **SDK 仅包含 arm64 真机架构，请在真机上运行与调试**（模拟器不可用）。
