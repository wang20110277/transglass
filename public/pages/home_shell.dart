import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/tg_theme.dart';
import 'dashboard_page.dart';
import 'devices_page.dart';
import 'content_page.dart';
import 'profile_page.dart';

/// App 主壳:四 Tab 底部导航(仪表盘/设备/内容/我的)。
/// 对应 legacy MainActivity:选中态亮绿 + 选中放大 1.08 + 再按一次返回退出。
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  static const List<Widget> _pages = [
    DashboardPage(),
    DevicesPage(),
    ContentPage(),
    ProfilePage(),
  ];

  DateTime _lastBackAt = DateTime.fromMillisecondsSinceEpoch(0);

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        final now = DateTime.now();
        if (now.difference(_lastBackAt).inMilliseconds < 2000) {
          SystemNavigator.pop();
        } else {
          _lastBackAt = now;
          _toast('再按一次返回键退出');
        }
      },
      child: Scaffold(
        body: _pages[_index],
        bottomNavigationBar: _TgBottomBar(
          index: _index,
          onTap: (i) => setState(() => _index = i),
        ),
      ),
    );
  }

  void _toast(String msg) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        content: Text(msg),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ));
  }
}

class _TabSpec {
  final IconData icon;
  final String label;
  const _TabSpec(this.icon, this.label);
}

/// 自绘底栏:深灰背景 + 上沿分隔线 + 选中亮绿放大 1.08。
class _TgBottomBar extends StatelessWidget {
  const _TgBottomBar({required this.index, required this.onTap});

  final int index;
  final void Function(int) onTap;

  // 底栏自持 Tab 规格(与主壳 _tabs 一致),避免跨类访问私有成员
  static const List<_TabSpec> _barTabs = [
    _TabSpec(Icons.dashboard_outlined, '仪表盘'),
    _TabSpec(Icons.devices_other_outlined, '设备'),
    _TabSpec(Icons.content_paste_outlined, '内容'),
    _TabSpec(Icons.person_outline, '我的'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: TgTheme.bar,
        border: Border(
          top: BorderSide(color: TgTheme.barTop, width: 1),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: TgTheme.bottomBarHeight,
          child: Row(
            children: [
              for (var i = 0; i < _barTabs.length; i++)
                Expanded(
                  child: _TabItem(
                    icon: _barTabs[i].icon,
                    label: _barTabs[i].label,
                    active: i == index,
                    onTap: () => onTap(i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  const _TabItem({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = active ? TgTheme.accent : TgTheme.inactive;
    return InkResponse(
      onTap: onTap,
      radius: 44,
      child: Padding(
        padding: const EdgeInsets.only(top: 8, bottom: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedScale(
              scale: active ? 1.08 : 1.0,
              duration: const Duration(milliseconds: 120),
              child: Icon(icon, size: 22, color: color),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 11,
                fontWeight: active ? FontWeight.w700 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
