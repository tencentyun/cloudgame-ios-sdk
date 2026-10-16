# TCAIDemo（云手机 Demo）

> 演示云手机（Cloud Android Instance）完整链路：登录鉴权 → 实例列表 → 实例控制（开关机 / 重启 / 截图 / 批量操作）→ 串流连接，覆盖 SDK 云手机能力（`AndroidInstance`、实例操作、群控）的主要接口用法。  
> 上级导航：[Demo/README.md](../README.md)、[仓库根 README](../../README.md)

## 结构（目录按页面划分）

```
TCAIDemo/
  Login/            -- 登录页
  InstanceList/     -- 实例列表
  InstanceControl/  -- 实例操作页（含批量操作、截图）
  Streaming/        -- 串流页（含串流统计信息展示）
  ExpServer/        -- 体验服请求封装
  Shared/           -- 共享组件
  Application/      -- 工程固定结构
  Resources/        -- 资源
```

- 类名前缀 `CAI`；无 storyboard（window + rootViewController 手写）；UI 使用系统原生控件（UIStackView / Auto Layout）。

## 运行

```bash
pod install && open TCAIDemo.xcworkspace
```

- 登录需要业务后台下发的 AccessToken（获取方式见[云渲染接入指南](../../Doc/云渲染接入指南.md)）。
- 最低支持 iOS 15.0；SDK 仅含 arm64 真机架构，请在真机上运行。
