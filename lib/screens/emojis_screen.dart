import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/keyboard_provider.dart';
import '../core/app_theme.dart';

class EmojisScreen extends StatelessWidget {
  const EmojisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<KeyboardProvider>(context, listen: false);
    final emojis = ['😀', '😂', '😍', '😎', '👍', '🔥', '❤️', '💡', '✨', '🙏', '👏', '🎉', '🚀', '⭐', '💻', '☕'];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('الوجوه التعبيرية'),
          backgroundColor: AppTheme.primaryDark,
        ),
        body: Padding(
          padding: const EdgeInsets.all(AppTheme.pagePadding),
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
            ),
            itemCount: emojis.length,
            itemBuilder: (context, index) {
              final emoji = emojis[index];
              return InkWell(
                onTap: () {
                  provider.insertCharacter(emoji);
                  Navigator.pop(context);
                },
                borderRadius: BorderRadius.circular(AppTheme.cardRadius),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppTheme.primaryDark,
                    borderRadius: BorderRadius.circular(AppTheme.cardRadius),
                    border: Border.all(color: AppTheme.turquoiseAccent.withValues(alpha: 0.3)),
                  ),
                  alignment: Alignment.center,
                  child: Text(emoji, style: const TextStyle(fontSize: 32)),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
