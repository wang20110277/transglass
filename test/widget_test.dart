import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// 相对路径直连公共层 public/(跨包根导入,与 lib/main.dart 同构)
import '../public/pages/home_shell.dart';
import '../public/widgets/tg_kit.dart';
import '../public/theme/tg_theme.dart';

void main() {
  Widget wrap(Widget child) => MaterialApp(
        theme: TgTheme.dark(),
        home: child,
      );

  testWidgets('主壳渲染四个 Tab 且默认选中仪表盘', (tester) async {
    await tester.pumpWidget(wrap(const HomeShell()));

    expect(find.text('仪表盘'), findsOneWidget);
    expect(find.text('设备'), findsOneWidget);
    expect(find.text('内容'), findsOneWidget);
    expect(find.text('我的'), findsOneWidget);

    // 仪表盘为默认首屏
    expect(find.text('传思眼镜 TG-1'), findsOneWidget);
    expect(find.text('连接状态'), findsOneWidget);
  });

  testWidgets('点击 Tab 可切换页面', (tester) async {
    await tester.pumpWidget(wrap(const HomeShell()));

    await tester.tap(find.text('设备'));
    await tester.pumpAndSettle();
    expect(find.text('序列号'), findsOneWidget);

    await tester.tap(find.text('内容'));
    await tester.pumpAndSettle();
    expect(find.text('暂无记录'), findsOneWidget);

    await tester.tap(find.text('我的'));
    await tester.pumpAndSettle();
    expect(find.text('退出应用'), findsOneWidget);
  });

  testWidgets('进度行渲染标签与百分比', (tester) async {
    await tester.pumpWidget(wrap(const Scaffold(
      body: TgProgressRow('显示亮度', 60),
    )));
    expect(find.text('显示亮度  60%'), findsOneWidget);
  });

  testWidgets('键值行渲染标签与值', (tester) async {
    await tester.pumpWidget(wrap(const Scaffold(
      body: TgRow('眼镜电量', '82%'),
    )));
    expect(find.text('眼镜电量'), findsOneWidget);
    expect(find.text('82%'), findsOneWidget);
  });
}
