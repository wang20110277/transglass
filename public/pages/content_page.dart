import 'package:flutter/material.dart';

import '../theme/tg_theme.dart';
import '../widgets/tg_kit.dart';

/// 内容页:hero + 使用记录时间线(占位)+ 更多内容。
class ContentPage extends StatelessWidget {
  const ContentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return TgScrollPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TgHero(title: '内容', subtitle: '使用记录与更多功能'),
          TgCard(
            title: '使用记录',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                TgText('暂无记录', size: 15),
                SizedBox(height: 4),
                TgText('连接眼镜后将自动同步使用记录',
                    color: TgTheme.textDim, size: 12),
              ],
            ),
          ),
          TgCard(
            title: '更多内容',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                TgText('提词板 · 翻译语言包 · 应用市场',
                    color: TgTheme.textDim, size: 13),
                SizedBox(height: 4),
                TgText('(v0.5+ 陆续开放)', color: TgTheme.textFaint, size: 12),
              ],
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
