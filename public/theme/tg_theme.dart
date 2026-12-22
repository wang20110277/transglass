import 'package:flutter/material.dart';

/// TransGlass 全局主题 —— DZZ 风格:纯黑背景 + 亮绿强调色
/// 色板与 legacy Android 版(BaseTabFragment/MainActivity)完全一致。
class TgTheme {
  TgTheme._();

  // —— 基础色板 ——
  static const Color bg = Color(0xFF000000);        // 纯黑背景
  static const Color bar = Color(0xFF171717);       // 底栏/卡片深灰
  static const Color barTop = Color(0xFF232323);    // 底栏上沿分隔
  static const Color inactive = Color(0xFF7A7A7A);  // 未选中灰
  static const Color accent = Color(0xFF00D200);    // 亮绿强调色
  static const Color track = Color(0xFF242424);     // 进度条轨道

  // —— 文字色板 ——
  static const Color text = Color(0xFFF2F2F2);
  static const Color textDim = Color(0xFF8A8A8A);
  static const Color textFaint = Color(0xFF555555);

  // —— hero 渐变(TL→BR) ——
  static const List<Color> heroGradient = [
    Color(0xFF0F9D4A),
    Color(0xFF07C855),
    Color(0xFF00D200),
  ];

  static const double cardRadius = 16;
  static const double heroRadius = 20;
  static const double bottomBarHeight = 60;

  static ThemeData dark() {
    final scheme = ColorScheme.dark(
      primary: accent,
      secondary: accent,
      surface: bar,
      onPrimary: Colors.black,
      onSurface: text,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: bg,
      appBarTheme: const AppBarTheme(
        backgroundColor: bg,
        foregroundColor: text,
        elevation: 0,
      ),
      fontFamily: null, // 跟随系统字体
    );
  }
}
