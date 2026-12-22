import 'package:flutter/material.dart';

import 'pages/home_shell.dart';
import 'theme/tg_theme.dart';

/// TransGlass 管理端入口。
/// 位于 public/ 内 —— 全平台共享层的真正入口。
///
/// lib/ 不再放 Dart 入口(analyzer 限制 lib 内不能用 ../ 跳出包根,
/// 而 public/ 作为独立源根没有此限制,test/ 已验证可相对 import)。
///
/// 运行/构建方式:
///   flutter run  -t public/main.dart
///   flutter build apk --target public/main.dart
///   flutter build ios --target public/main.dart
void main() {
  runApp(const TransGlassApp());
}

class TransGlassApp extends StatelessWidget {
  const TransGlassApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TransGlass',
      debugShowCheckedModeBanner: false,
      theme: TgTheme.dark(),
      home: const HomeShell(),
    );
  }
}
