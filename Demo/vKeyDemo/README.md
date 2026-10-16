# vKeyDemo（虚拟按键 Demo）

> 演示 TCRVKey 自定义虚拟按键 SDK：加载 `.cfg` 按键布局文件、按键渲染与事件分发，含手柄配置示例。  
> 上级导航：[Demo/README.md](../README.md)、[仓库根 README](../../README.md)

## 结构

- `vKeyDemo/`：源码（AppDelegate、SceneDelegate、ViewController、main.m）。
  - `lol_5v5.cfg`：手游按键布局配置。
  - `tcg_default_ps4.cfg`：手柄布局配置示例。
- `Podfile`：`TCRVKey`（依赖 TCRSDK）。

## 运行

```bash
pod install && open vKeyDemo.xcworkspace
```

布局配置可自行编辑，或使用 Android 端的 vktool 工具可视化生成（布局格式双端通用）。SDK 仅含 arm64 真机架构，请在真机上运行。

## 相关文档

[自定义虚拟按键](../../Doc/自定义虚拟按键.md)、[Virtual Key Quick Start](../../Doc/Virtual_Key_Quick_Start_EN-US.md)
