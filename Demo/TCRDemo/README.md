# TCRDemo（综合体验 Demo，云游戏/云渲染场景）

> 演示完整串流体验：游戏/应用列表 → 连接串流 → 画面渲染与交互 → 设置项；支持多端配置文件。  
> 上级导航：[Demo/README.md](../README.md)、[仓库根 README](../../README.md)

## 结构

- `TCGDemo/`：源码主体（类前缀 `TCGDemo`）。
  - `TCGDemoGameListVC` / `TCGDemoGameListView`：游戏列表页（入口）。
  - `TCGDemoGamePlayVC`：串流主页面（渲染视图、触控交互、调试信息）。
  - `TCGDemoSettingView` / `TCGDemoMultiSettingView`：设置面板。
  - `AudioQueuePlay`、`audio_capture/`：音频播放与采集示例。
  - `experience/`：体验码登录相关。
  - `lol_5v5.cfg` 等：虚拟按键布局配置。
- `Podfile`：TCRSDK（+ TCRVKey 可选）。

## 运行

```bash
pod install && open TCRDemo.xcworkspace
```

- 体验码在腾讯云控制台生成；或自建业务后台获取会话参数。
- SDK 仅含 arm64 真机架构，请在真机上运行。
