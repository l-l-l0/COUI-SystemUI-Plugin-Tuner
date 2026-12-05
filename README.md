# COUI SystemUI Plugin Tuner

给 **PUI Themed** 打辅助的美化模块 —— 但也可以单独使用。

主目的是配合 PUI Themed 使用，让 ColorOS 的界面细节更统一、更顺手；
不装 PUI Themed 也能跑，只是少掉那部分联动的观感。

## 功能

- **全面屏手势**：胶囊透明度 / 上下高度 / 左右宽度自适应、背景模糊、侧滑长按延时
- **流体云 / 实时通知**：透明样式、展开卡片底色
- **磁贴与图标**：磁贴图标适配、图标集
- **全景虚拟屏**：解锁三分屏与多浮窗数量限制（需要 LSPosed 作用域含「系统框架」）
- **相机 / 相册**：Live Photo 与拍摄参数钩子
- **界面**：PUI 主题、无缝转场、弹窗背景模糊

## 环境

- Android 14+（ColorOS / OPPO / OnePlus）
- LSPosed（模块声明 API 93，作用域需包含 `android`、`com.android.systemui`、
  `com.oplus.systemui.plugins`、`com.oplus.pscanvas` 等）

> 改动「全景虚拟屏」后需要重启手机：hook 装在 system_server 里，
> 只有重启才会重新加载。

## 构建

```bash
./gradlew assembleRelease
```

产物在 `app/build/outputs/apk/release/`。

## 仓库

https://github.com/sakurakingfifth-debug/COUI-SystemUI-Plugin-Tuner

## 致谢

- 主作者：[天伞桜](https://github.com/sakurakingfifth-debug)
- 协作者：[immorgue](https://github.com/immorgue)
