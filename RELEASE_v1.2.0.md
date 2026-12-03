## Painting Gallery v1.2.0 — Release Notes

**Multi-language support update** 🌐

### ✨ What's New

- **多语言切换** — 新增 4 种语言支持：中文、English、日本語、ไทย
- **设置入口** — 首页搜索框最左侧新增齿轮按钮，点击弹出左侧设置抽屉
- **抽屉式设置面板** — 采用 Material Drawer 从左侧滑出，内含语言切换列表
- **即时切换** — 选择语言后 UI 全部文案瞬间刷新，无需重启应用

### 📦 Technical Details

- 新增 `lib/i18n/` 模块：
  - `translations.dart` — 四语言翻译字典（80+ key），支持带参数的模板字符串
  - `language_controller.dart` — `ChangeNotifier` 单例控制器，负责语言状态管理与通知
- 通过 `AnimatedBuilder` 监听控制器，语言变更时自动重建 `MaterialApp`
- 全应用硬编码中文已替换为可翻译文案（首页、相册列表、相册详情、作品详情、启动页）
- 未引入 `intl` 等外部依赖，纯手写 Map 方案，可自由扩展更多语言

### 📁 Changed Files

```
新增: lib/i18n/translations.dart
新增: lib/i18n/language_controller.dart
修改: lib/main.dart
修改: lib/pages/home_page.dart        (齿轮按钮 + 抽屉 + 翻译接入)
修改: lib/pages/albums_page.dart
修改: lib/pages/album_detail_page.dart
修改: lib/pages/detail_page.dart
修改: lib/pages/splash_page.dart
修改: pubspec.yaml  (版本 1.1.0+2 → 1.2.0+3)
```

### 🔤 支持的语言

| 代码 | 语言 |
|------|------|
| zh | 中文 |
| en | English |
| ja | 日本語 |
| th | ไทย |

### ▶️ 如何切换

首页瀑布流 → 搜索框左侧 ⚙️ 齿轮 → 左侧抽屉 → 语言切换 → 点选即可

---

### 📎 附件

- APK: `painting-gallery-v1.2.0.apk` (47.5 MB)
