import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/keyboard_provider.dart';
import '../core/app_theme.dart';
import 'keyboard_key.dart';

class BottomControlRow extends StatelessWidget {
  const BottomControlRow({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<KeyboardProvider>(context);

    return Row(
      children: [
        KeyboardKeyWidget(
          label: '@?!',
          backgroundColor: AppTheme.primaryDark,
          textColor: AppTheme.turquoiseAccent,
          onTap: () => provider.setLayout(KeyboardLayout.symbols),
        ),
        KeyboardKeyWidget(
          label: 'ميكروفون (ع)',
          backgroundColor: provider.isVoiceTyping ? AppTheme.emeraldAccent : AppTheme.primaryDark,
          textColor: Colors.white,
          onTap: () => provider.toggleVoiceTyping(),
        ),
        const KeyboardKeyWidget(
          label: ' ',
          flexFit: FlexFit.tight,
        ),
        const KeyboardKeyWidget(
          label: '.',
        ),
        KeyboardKeyWidget(
          label: '↵',
          backgroundColor: AppTheme.turquoiseAccent,
          textColor: Colors.black,
          onTap: () => provider.insertCharacter('\n'),
        ),
      ],
    );
  }
}
