import 'package:flutter/material.dart';
import 'keyboard_key.dart';

class NumberRow extends StatelessWidget {
  const NumberRow({super.key});

  @override
  Widget build(BuildContext context) {
    final numbers = [
      {'main': '1', 'sub': '!'},
      {'main': '2', 'sub': '@'},
      {'main': '3', 'sub': '#'},
      {'main': '4', 'sub': '\$'},
      {'main': '5', 'sub': '%'},
      {'main': '6', 'sub': '^'},
      {'main': '7', 'sub': '&'},
      {'main': '8', 'sub': '*'},
      {'main': '9', 'sub': '('},
      {'main': '0', 'sub': ')'},
      {'main': '؟', 'sub': '؟'},
    ];

    return Row(
      children: numbers.map((item) {
        return KeyboardKeyWidget(
          label: item['main']!,
          subLabel: item['sub'],
        );
      }).toList(),
    );
  }
}
