[English document](README_EN-US.md)

# 腾讯应用云渲染 iOS

## 一、仓库介绍

该工程提供了集成腾讯应用云渲染SDK的简单应用示例，能够让您快速体验云渲染的运行效果。

同时还提供了快速入门的集成指引，帮您快速完成腾讯应用云渲染 SDK的接入。

如果您需要实现一些进阶的功能，我们还提供了使用进阶指引。

## 二、快速入门

1、快速体验云渲染  
进入Demo下的工程目录，执行 **pod install** 安装SDK库文件，然后打开生成的 **.xcworkspace**（不是 .xcodeproj）运行即可快速体验云渲染示例。SDK库文件更新后，执行 **pod update** 即可。

2、虚拟按键快速接入  
如果您需要在您的应用中集成灵活可配置的游戏按键布局，请参考[虚拟接入文档](Doc/自定义虚拟按键.md)。

## 三、SDK集成

### 集成方式

在Podfile中添加

```
pod 'TCRSDK', :git => "https://github.com/tencentyun/cloudgame-ios-sdk.git"

# 虚拟按键可选库
# pod 'TCRVKey', :git => "https://github.com/tencentyun/cloudgame-ios-sdk.git"
```

### 包大小

ios framework合计大小约7MB

### 版本

我们会定期更新SDK的功能，您可以在本工程SDK目录下获取最新的版本。

你还可以查看SDK的发布历史，了解各版本的变更信息。

## 四、相关链接

[腾讯云应用云渲染解决方案](https://cloud.tencent.com/document/product/1547)  
[腾讯云云游戏解决方案](https://cloud.tencent.com/solution/gs)  
[API详细文档](https://tencentyun.github.io/cloudgame-ios-sdk/)

---

## 附：仓库结构与使用要点

### 目录结构

| 目录                        | 说明                                                                                          |
| ------------------------- | ------------------------------------------------------------------------------------------- |
| [`SDK/`](SDK/README.md)   | 预编译 Framework：TCRSDK（主 SDK）、TWEBRTC（底层 WebRTC 库）、TCRVkey（虚拟按键）、TCRPROXYSDK（代理）、TCGARKit     |
| [`Demo/`](Demo/README.md) | 4 个示例工程：simpleDemo（最简接入）/ TCRDemo（综合体验）/ TCAIDemo（云手机）/ vKeyDemo（虚拟按键），均通过 CocoaPods 依赖 SDK |
| [`Doc/`](Doc/README.md)   | 接入文档、API 概览、历史版本发布记录                                                                        |
| `*.podspec`               | CocoaPods 规格文件（TCRSDK / TCRVKey / TCRPROXYSDK / TCGARKit）                                   |
| `README_EN-US.md`         | 英文版仓库说明                                                                                     |

### 使用要点

- Demo 必须用 `.xcworkspace` 打开构建（由 `pod install` 生成，**不是** `.xcodeproj`）。
- Demo 的 Podfile 通过 `:tag` 指定 SDK 版本；更新版本时修改 tag 后执行 `pod update`。
- SDK 与 Demo 最低支持 iOS 15.0；各 Framework 的架构说明见 [SDK/README.md](SDK/README.md)。
