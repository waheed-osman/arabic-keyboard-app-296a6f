import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/keyboard_provider.dart';
import '../core/app_theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<KeyboardProvider>(context);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('إعدادات لوحة المفاتيح'),
          backgroundColor: AppTheme.primaryDark,
        ),
        body: ListView(
          padding: const EdgeInsets.all(AppTheme.pagePadding),
          children: [
            Card(
              color: AppTheme.primaryDark,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTheme.cardRadius)),
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text('الصوت عند الضغط', style: TextStyle(color: Colors.white)),
                    subtitle: const Text('تشغيل صوت نقرات المفاتيح', style: TextStyle(color: Colors.white38)),
                    value: provider.isSoundEnabled,
                    activeColor: AppTheme.turquoiseAccent,
                    onChanged: (val) => provider.toggleSound(val),
                  ),
                  const Divider(color: Colors.white24, height: 1),
                  SwitchListTile(
                    title: const Text('الاهتزاز عند الضغط', style: TextStyle(color: Colors.white)),
                    subtitle: const Text('تفعيل ردود الفعل اللمسية', style: TextStyle(color: Colors.white38)),
                    value: provider.isVibrationEnabled,
                    activeColor: AppTheme.turquoiseAccent,
                    onChanged: (val) => provider.toggleVibration(val),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Card(
              color: AppTheme.primaryDark,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTheme.cardRadius)),
              child: ListTile(
                leading: const Icon(Icons.info_rounded, color: AppTheme.turquoiseAccent),
                title: const Text('حول التطبيق', style: TextStyle(color: Colors.white)),
                subtitle: const Text('لوحة المفاتيح العربية الذكية - الإصدار 1.0.0', style: TextStyle(color: Colors.white38)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
