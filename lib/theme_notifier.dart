import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

// 1. สร้างคลาส Notifier เพื่อเก็บ Logic
class ThemeNotifier extends Notifier<ThemeMode> {
  // กำหนดค่าเริ่มต้นเป็น Light Mode
  @override
  ThemeMode build() => ThemeMode.light;

  // ฟังก์ชันสลับสถานะ
  void toggleTheme() {
    state = (state == ThemeMode.light) ? ThemeMode.dark : ThemeMode.light;
  }
}

// 2. ประกาศ NotifierProvider เพื่อให้ภายนอกเรียกใช้
final themeProvider = NotifierProvider<ThemeNotifier, ThemeMode>(
  ThemeNotifier.new,
);
