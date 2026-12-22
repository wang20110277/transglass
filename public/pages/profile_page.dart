import 'package:flutter/material.dart';

import '../theme/tg_theme.dart';
import '../widgets/tg_kit.dart';

/// 我的页:hero + 账号 + 设置入口 + 关于 + 退出按钮。
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return TgScrollPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TgHero(title: '我的', subtitle: '账号与偏好设置'),
          TgCard(
            title: '账号',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                TgText('未登录', size: 16),
                SizedBox(height: 4),
                TgText('登录后可同步设备与内容 (v1.0 开放)',
                    color: TgTheme.textDim, size: 12),
              ],
            ),
          ),
          TgCard(
            title: '设置',
            child: Column(
              children: const [
                TgRow('语言', '跟随系统'),
                TgRow('主题', '绿色 · 深色'),
                TgRow('通知转发规则', '未配置'),
              ],
            ),
          ),
          TgCard(
            title: '关于',
            child: Column(
              children: const [
                TgRow('版本', 'v0.3 (Flutter)'),
                TgRow('框架', 'Flutter · 公共层 public/'),
              ],
            ),
          ),
          TgCard(
            child: TgText('隐私政策 · 开源许可',
                color: TgTheme.textDim, size: 13),
          ),
          const TgExitButton(),
        ],
      ),
    );
  }
}
