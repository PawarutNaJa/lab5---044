import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'theme_notifier.dart';

void main() {
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // เฝ้าดูการเปลี่ยนแปลงของ themeProvider
    final themeMode = ref.watch(themeProvider);

    return MaterialApp(
      title: 'Student Activity App',
      themeMode: themeMode, // ใช้ค่าจาก Provider
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('ระบบบันทึกกิจกรรมนิสิต')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              themeMode == ThemeMode.light
                  ? Icons.wb_sunny
                  : Icons.nightlight_round,
              size: 100,
              color: themeMode == ThemeMode.light ? const Color.fromARGB(255, 237, 21, 21) : const Color.fromARGB(255, 236, 240, 246),
            ),
            const SizedBox(height: 20),
            Text(
              'ขณะนี้คุณกำลังใช้โหมด: ${themeMode == ThemeMode.light ? "กลางวัน" : "กลางคืน"}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: themeMode == ThemeMode.light
                    ? Colors.orange
                    : Colors.blueGrey,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                // เรียกใช้ Method toggleTheme() ผ่าน notifier
                ref.read(themeProvider.notifier).toggleTheme();
              },
              child: const Text('สลับโหมดหน้าจอ'),
            ),
          ],
        ),
      ),
    );
  }
}
