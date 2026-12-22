import 'package:flutter/material.dart';

import '../theme/tg_theme.dart';
import '../widgets/tg_kit.dart';

/// 设备页:hero + 已绑定设备信息 + 设备操作(占位)。
class DevicesPage extends StatelessWidget {
  const DevicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return TgScrollPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TgHero(title: '设备', subtitle: '1 台眼镜已绑定'),
          TgCard(
            title: '传思眼镜 TG-1',
            child: Column(
              children: const [
                TgRow('型号', 'TransGlass TG-1'),
                TgRow('序列号', 'TG1-2026-000001'),
                TgRow('固件版本', 'v0.9.1'),
                TgRow('MAC 地址', '00:11:22:33:44:55'),
                TgRow('连接状态', '已连接'),
              ],
            ),
          ),
          TgCard(
            title: '设备操作',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                TgText('重命名 · 解除绑定 · 固件升级',
                    color: TgTheme.textDim, size: 13),
                SizedBox(height: 4),
                TgText('(v0.2+ 开放)', color: TgTheme.textFaint, size: 12),
              ],
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
