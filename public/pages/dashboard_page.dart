import 'package:flutter/material.dart';

import '../theme/tg_theme.dart';
import '../widgets/tg_kit.dart';

/// 仪表盘:hero 状态卡 + 设备信息 + 快捷调节(进度条)+ 今日概览。
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return TgScrollPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TgHero(title: '传思眼镜 TG-1', subtitle: '已连接 · 电量 82%'),
          TgCard(
            child: Column(
              children: const [
                TgRow('连接状态', '已连接', valueColor: TgTheme.accent),
                TgRow('眼镜电量', '82%'),
                TgRow('佩戴状态', '未佩戴'),
                TgRow('信号强度', '-52 dBm'),
              ],
            ),
          ),
          TgCard(
            title: '快捷调节',
            child: Column(
              children: const [
                TgProgressRow('显示亮度', 60),
                TgProgressRow('媒体音量', 40),
                TgRow('影院模式', '关闭'),
                TgRow('勿扰模式', '关闭'),
              ],
            ),
          ),
          TgCard(
            title: '今日概览',
            child: Column(
              children: const [
                TgRow('使用时长', '0 分钟'),
                TgRow('通知转发', '0 条'),
              ],
            ),
          ),
          TgCard(
            child: TgText('固件已是最新版本 (v0.9.1)',
                color: TgTheme.textFaint, size: 13),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
