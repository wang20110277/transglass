import 'dart:io' show Platform;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/tg_theme.dart';

/// 公共 UI 套件:滚屏页 / hero 卡 / 圆角信息卡 / 键值行 / 文本行 / 进度行 / 退出按钮
/// 对应 legacy BaseTabFragment 中的各个 add* 辅助方法。

/// Tab 页通用滚动容器:纯黑背景 + 统一内边距(对应 legacy ScrollView + page)。
class TgScrollPage extends StatelessWidget {
  const TgScrollPage({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: TgTheme.bg,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics()),
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        child: child,
      ),
    );
  }
}

/// 顶部绿色渐变 hero 卡(标题 + 副标题)。
class TgHero extends StatelessWidget {
  const TgHero({super.key, required this.title, this.subtitle});

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: TgTheme.heroGradient,
        ),
        borderRadius: BorderRadius.circular(TgTheme.heroRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  color: Colors.white, fontSize: 24, fontWeight: FontWeight.w700)),
          if (subtitle != null) ...[
            const SizedBox(height: 6),
            Text(subtitle!,
                style: const TextStyle(color: Colors.white70, fontSize: 13)),
          ],
        ],
      ),
    );
  }
}

/// 圆角深灰卡片容器,可选标题。
class TgCard extends StatelessWidget {
  const TgCard({super.key, this.title, required this.child});

  final String? title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: TgTheme.bar,
        borderRadius: BorderRadius.circular(TgTheme.cardRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            Text(title!,
                style: const TextStyle(
                    color: TgTheme.text,
                    fontSize: 15,
                    fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),
          ],
          child,
        ],
      ),
    );
  }
}

/// 卡片内一行「标签:值」。值默认亮色,可指定颜色(如连接状态用亮绿)。
class TgRow extends StatelessWidget {
  const TgRow(this.label, this.value, {super.key, this.valueColor});

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(label,
                style: const TextStyle(color: TgTheme.textDim, fontSize: 14)),
          ),
          Text(value,
              style: TextStyle(color: valueColor ?? TgTheme.text, fontSize: 14)),
        ],
      ),
    );
  }
}

/// 卡片内独立文本。
class TgText extends StatelessWidget {
  const TgText(this.text, {super.key, this.color, this.size = 14});

  final String text;
  final Color? color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: TextStyle(color: color ?? TgTheme.text, fontSize: size));
  }
}

/// 带横向圆角进度条的行(如显示亮度/媒体音量)。
class TgProgressRow extends StatelessWidget {
  const TgProgressRow(this.label, this.percent, {super.key});

  final String label;
  final int percent;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 6, bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$label  $percent%',
              style: const TextStyle(color: TgTheme.textDim, fontSize: 13)),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: SizedBox(
              height: 6,
              child: LinearProgressIndicator(
                value: percent / 100,
                backgroundColor: TgTheme.track,
                valueColor: const AlwaysStoppedAnimation(TgTheme.accent),
                minHeight: 6,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 退出应用按钮:红字圆角描边,点击退出 App。
/// 注:iOS 平台按 HIG 不允许代码主动退出,弹提示说明。
class TgExitButton extends StatelessWidget {
  const TgExitButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 46,
      margin: const EdgeInsets.only(top: 18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF666666)),
      ),
      child: TextButton(
        onPressed: () => _exit(context),
        style: TextButton.styleFrom(
          foregroundColor: const Color(0xFFE53935),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
        child: const Text('退出应用',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
      ),
    );
  }

  void _exit(BuildContext context) {
    if (Platform.isIOS) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(
          content: Text('iOS 请按 Home 键/上滑退出应用'),
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 2),
        ));
      return;
    }
    SystemNavigator.pop();
  }
}
