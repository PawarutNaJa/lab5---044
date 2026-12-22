import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:lab5/main.dart';
import 'package:lab5/theme_notifier.dart';

void main() {
  test('ThemeNotifier starts in light mode and toggles properly', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    expect(container.read(themeProvider), ThemeMode.light);

    container.read(themeProvider.notifier).toggleTheme();
    expect(container.read(themeProvider), ThemeMode.dark);

    container.read(themeProvider.notifier).toggleTheme();
    expect(container.read(themeProvider), ThemeMode.light);
  });

  testWidgets('HomeScreen toggles between light mode and dark mode', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MyApp(),
      ),
    );

    // ตรวจสอบสถานะเริ่มต้น (Light Mode)
    expect(find.text('ระบบบันทึกกิจกรรมนิสิต'), findsOneWidget);
    expect(find.text('ขณะนี้คุณกำลังใช้โหมด: กลางวัน'), findsOneWidget);
    expect(find.text('ขณะนี้คุณกำลังใช้โหมด: กลางคืน'), findsNothing);
    expect(find.byIcon(Icons.wb_sunny), findsOneWidget);
    expect(find.byIcon(Icons.nightlight_round), findsNothing);

    final lightIcon = tester.widget<Icon>(find.byIcon(Icons.wb_sunny));
    expect(lightIcon.size, 100);
    expect(lightIcon.color, Colors.orange);

    MaterialApp app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.title, 'Student Activity App');
    expect(app.themeMode, ThemeMode.light);

    BuildContext scaffoldContext = tester.element(find.byType(Scaffold));
    expect(Theme.of(scaffoldContext).brightness, Brightness.light);

    // กดปุ่มสลับโหมด -> Dark Mode
    await tester.tap(find.widgetWithText(ElevatedButton, 'สลับโหมดหน้าจอ'));
    await tester.pumpAndSettle();

    expect(find.text('ขณะนี้คุณกำลังใช้โหมด: กลางคืน'), findsOneWidget);
    expect(find.text('ขณะนี้คุณกำลังใช้โหมด: กลางวัน'), findsNothing);
    expect(find.byIcon(Icons.nightlight_round), findsOneWidget);
    expect(find.byIcon(Icons.wb_sunny), findsNothing);

    final darkIcon = tester.widget<Icon>(find.byIcon(Icons.nightlight_round));
    expect(darkIcon.size, 100);
    expect(darkIcon.color, Colors.blue);

    app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);

    scaffoldContext = tester.element(find.byType(Scaffold));
    expect(Theme.of(scaffoldContext).brightness, Brightness.dark);

    // กดปุ่มสลับโหมดอีกครั้ง -> กลับเป็น Light Mode
    await tester.tap(find.widgetWithText(ElevatedButton, 'สลับโหมดหน้าจอ'));
    await tester.pumpAndSettle();

    expect(find.text('ขณะนี้คุณกำลังใช้โหมด: กลางวัน'), findsOneWidget);
    expect(find.byIcon(Icons.wb_sunny), findsOneWidget);

    app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.light);

    scaffoldContext = tester.element(find.byType(Scaffold));
    expect(Theme.of(scaffoldContext).brightness, Brightness.light);
  });
}
