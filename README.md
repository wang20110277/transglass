# transglass

传思眼镜 · 管理端 App（TransGlass · Glass Management Side App）。

## 项目结构（Flutter 多端）

```
transglass/
├── public/                 # 公共部分（全平台共享，纯 Dart）
│   ├── main.dart           #   应用入口（用 -t 指定）
│   ├── theme/              #   主题色板（纯黑 + 亮绿 #00D200）
│   ├── widgets/            #   通用组件（hero 卡/信息卡/键值行/进度行…）
│   └── pages/              #   四 Tab 页面（仪表盘/设备/内容/我的）
├── lib/main.dart           # 兼容占位（真正入口在 public/main.dart）
├── test/                   # Widget 测试（4 用例全绿）
├── android/                # Android 宿主（包名 com.trans.glass，minSdk 26）
├── ios/                    # iOS 宿主（Bundle ID com.trans.glass）
├── legacy_android/         # 旧 Termux 原生 Java 实现（归档参考）
├── legacy_build.sh         # 旧 Termux 构建脚本（归档参考）
└── docs/                   # design.md / roadmap.md
```

## 开发

```bash
flutter pub get
flutter analyze                 # 0 error（仅 info 级 const 建议）
flutter test                    # 4/4 通过

# 运行（注意 -t 指定公共层入口）
flutter run  -t public/main.dart

# 构建
flutter build apk --release --target public/main.dart      # Android
flutter build ios --release --target public/main.dart      # iOS（模拟器用 build ios --debug）
```

## 为什么入口在 public/ 而不是 lib/？

Dart analyzer 限制：`lib/` 内的文件不能用 `../` 相对路径跳出包根，
而 `public/`、`test/` 无此限制（已实测验证）。因此：
- 真正入口 `public/main.dart` 与全部 UI 代码同居公共层
- `lib/main.dart` 仅留兼容占位（IDE 默认找 lib/main.dart）

## 平台差异说明

- **退出应用按钮**：Android 走 `SystemNavigator.pop()`；iOS 按 HIG 不允许代码主动退出，改为提示上滑退出。
- **应用名**：Android 双语（默认 TransGlass，中文环境显示 传思眼镜）；iOS 显示名 TransGlass。
- **图标**：两平台均由 `icon_sq.png` 生成；Android 自适应图标纯黑背景 + `fg.png` 前景。

## 环境要求

- Flutter 3.24.5（Dart 3.5.4）——本机构建机为 macOS 13.7.8，
  更高版本 Flutter（3.44+/3.50）的 Dart VM 要求 macOS 14+ 无法运行
- Xcode 15.2（iOS 构建）
- JDK 21（Android Gradle 8.4-8.7 兼容区间）

## 版本

- v0.3.0 —— Flutter 化改造：公共层 `public/` + 平台层 `android/` `ios/`
- v0.2 —— 旧 Termux 原生构建（见 legacy_*，归档）
