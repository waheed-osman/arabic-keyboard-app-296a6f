import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/keyboard_provider.dart';
import '../core/app_theme.dart';
import 'keyboard_key.dart';

class KeyboardRows extends StatelessWidget {
  const KeyboardRows({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<KeyboardProvider>(context);

    if (provider.layout == KeyboardLayout.english) {
      return Column(
        children: [
          Row(children: ['q', 'w', 'e', 'r', 't', 'y', 'u', 'i', 'o', 'p'].map((e) => KeyboardKeyWidget(label: e)).toList()),
          Row(children: ['a', 's', 'd', 'f', 'g', 'h', 'j', 'k', 'l'].map((e) => KeyboardKeyWidget(label: e)).toList()),
          Row(children: [
            ...['z', 'x', 'c', 'v', 'b', 'n', 'm'].map((e) => KeyboardKeyWidget(label: e)),
            KeyboardKeyWidget(
              label: '⌫',
              backgroundColor: AppTheme.primaryDark,
              onTap: () => provider.backspace(),
            ),
          ]),
        ],
      );
    }

    // Arabic standard rows
    final row1 = [
      {'m': 'ض', 's': 'َ'},
      {'m': 'ص', 's': 'ً'},
      {'m': 'ث', 's': 'ُ'},
      {'m': 'ق', 's': 'ٌ'},
      {'m': 'ف', 's': 'إ'},
      {'m': 'غ', 's': '‘'},
      {'m': 'ع', 's': '÷'},
      {'m': 'ه', 's': '×'},
      {'m': 'خ', 's': '؛'},
      {'m': 'ح', 's': '<'},
      {'m': 'ج', 's': '>'},
      {'m': 'ط', 's': ''},
    ];

    final row2 = [
      {'m': 'ش', 's': 'ِ'},
      {'m': 'س', 's': 'ٍ'},
      {'m': 'ي', 's': ']'},
      {'m': 'ب', 's': '['},
      {'m': 'ل', 's': 'لإ'},
      {'m': 'ا', 's': 'أ'},
      {'m': 'ت', 's': 'ـ'},
      {'m': 'ن', 's': '،'},
      {'m': 'م', 's': '/'},
      {'m': 'ك', 's': ':'},
      {'m': 'ذ', 's': '"'},
    ];

    final row3 = [
      {'m': 'ئ', 's': '~'},
      {'m': 'ء', 's': 'ْ'},
      {'m': 'ؤ', 's': ''} ,
      {'m': 'ر', 's': '{'},
      {'m': 'لا', 's': 'لأ'},
      {'m': 'ى', 's': '‘'},
      {'m': 'ة', 's': '’'},
      {'m': 'و', 's': ','},
      {'m': 'ز', 's': '.'},
      {'m': 'ظ', 's': '؟'},
    ];

    return Column(
      children: [
        Row(children: row1.map((e) => KeyboardKeyWidget(label: e['m']!, subLabel: e['s'])).toList()),
        Row(children: row2.map((e) => KeyboardKeyWidget(label: e['m']!, subLabel: e['s'])).toList()),
        Row(
          children: [
            ...row3.map((e) => KeyboardKeyWidget(label: e['m']!, subLabel: e['s'])),
            Expanded(
              flex: 2,
              child: Container(
                margin: const EdgeInsets.all(3),
                child: Material(
                  color: AppTheme.primaryDark,
                  borderRadius: BorderRadius.circular(10),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: () => provider.backspace(),
                    child: const SizedBox(
                      height: 44,
                      child: Center(
                        child: Icon(Icons.backspace_rounded, color: AppTheme.turquoiseAccent, size: 20),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
