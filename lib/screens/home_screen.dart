import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/keyboard_provider.dart';
import '../core/app_theme.dart';
import '../widgets/keyboard_key.dart';
import '../widgets/os_navigation_bar.dart';
import 'settings_screen.dart';
import 'clipboard_screen.dart';
import 'calculator_screen.dart';
import 'emojis_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<KeyboardProvider>(context);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppTheme.surfaceDark,
        body: SafeArea(
          child: Column(
            children: [
              // Text Output Display Area
              Expanded(
                flex: 2,
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.all(12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryDark,
                    borderRadius: BorderRadius.circular(AppTheme.cardRadius),
                    border: Border.all(color: AppTheme.turquoiseAccent.withValues(alpha: 0.3), width: 1.5),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 10,
                                height: 10,
                                decoration: const BoxDecoration(
                                  color: AppTheme.turquoiseAccent,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Text('لوحة المفاتيح الذكية', style: TextStyle(color: AppTheme.turquoiseAccent, fontWeight: FontWeight.bold)),
                            ],
                          ),
                          IconButton(
                            icon: const Icon(Icons.copy_rounded, color: Colors.white70, size: 20),
                            onPressed: () {
                              if (provider.currentText.isNotEmpty) {
                                provider.addToClipboard(provider.currentText);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('تم نسخ النص إلى الحافظة')),
                                );
                              }
                            },
                            tooltip: 'نسخ',
                          ),
                        ],
                      ),
                      const Divider(color: Colors.white24),
                      Expanded(
                        child: SingleChildScrollView(
                          child: Text(
                            provider.currentText.isEmpty ? 'اكتب شيئاً هنا...' : provider.currentText,
                            style: TextStyle(
                              color: provider.currentText.isEmpty ? Colors.white38 : Colors.white,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Top Keyboard Tool Bar
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                color: AppTheme.primaryDark,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.settings_rounded, color: AppTheme.turquoiseAccent),
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen())),
                      tooltip: 'الإعدادات',
                    ),
                    IconButton(
                      icon: const Icon(Icons.emoji_emotions_rounded, color: AppTheme.turquoiseAccent),
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const EmojisScreen())),
                      tooltip: 'الوجوه التعبيرية',
                    ),
                    IconButton(
                      icon: const Icon(Icons.assignment_rounded, color: AppTheme.turquoiseAccent),
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ClipboardScreen())),
                      tooltip: 'الحافظة',
                    ),
                    IconButton(
                      icon: const Icon(Icons.calculate_rounded, color: AppTheme.turquoiseAccent),
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CalculatorScreen())),
                      tooltip: 'الآلة الحاسبة',
                    ),
                    IconButton(
                      icon: const Icon(Icons.content_cut_rounded, color: Colors.white70),
                      onPressed: () => provider.clearText(),
                      tooltip: 'مسح الكل',
                    ),
                    GestureDetector(
                      onTap: () => provider.setLayout(KeyboardLayout.english),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: provider.layout == KeyboardLayout.english ? AppTheme.turquoiseAccent : AppTheme.keyBgDark,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text('En', style: TextStyle(color: provider.layout == KeyboardLayout.english ? Colors.black : Colors.white, fontWeight: FontWeight.bold)),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => provider.setLayout(KeyboardLayout.arabic),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: provider.layout == KeyboardLayout.arabic ? AppTheme.turquoiseAccent : AppTheme.keyBgDark,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text('ع', style: TextStyle(color: provider.layout == KeyboardLayout.arabic ? Colors.black : Colors.white, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ],
                ),
              ),

              // Main Keyboard Keys Area
              Container(
                padding: const EdgeInsets.all(8),
                color: AppTheme.surfaceDark,
                child: Column(
                  children: [
                    // Number row
                    const NumberRow(),
                    const SizedBox(height: 6),
                    // Letter rows based on current layout
                    const KeyboardRows(),
                    const SizedBox(height: 6),
                    // Bottom control row
                    const BottomControlRow(),
                  ],
                ),
              ),

              // OS Navigation Bar
              const OsNavigationBar(),
            ],
          ),
        ),
      ),
    );
  }
}
