# simpleDemo（最简接入演示）

> 演示 TCRSDK 最小接入路径：初始化 SDK → 创建会话 → 渲染画面与触控交互。代码集中在一个 `ViewController`，适合作为接入起点阅读。  
> 上级导航：[Demo/README.md](../README.md)、[仓库根 README](../../README.md)

## 工程

- `simpleDemo/`：源码（AppDelegate、SceneDelegate、ViewController、main.m）。
- `Podfile`：`pod 'TCRSDK', :git => "https://github.com/tencentyun/cloudgame-ios-sdk.git", :tag => '3.17.0'`。

## 运行

```bash
pod install && open simpleDemo.xcworkspace
```

- 运行前需在 `ViewController` 中填入有效的连接参数（体验码或业务后台下发的 Token / AccessInfo）。
- SDK 仅含 arm64 真机架构，请在真机上运行。
