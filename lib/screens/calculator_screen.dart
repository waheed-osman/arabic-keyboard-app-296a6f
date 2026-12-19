import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/keyboard_provider.dart';
import '../core/app_theme.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _calcDisplay = '0';
  double _num1 = 0;
  String _operator = '';
  bool _clearNext = false;

  void _onCalcBtn(String val) {
    setState(() {
      if (val == 'C') {
        _calcDisplay = '0';
        _num1 = 0;
        _operator = '';
      } else if (val == '+' || val == '-' || val == '×' || val == '÷') {
        _num1 = double.tryParse(_calcDisplay) ?? 0;
        _operator = val;
        _clearNext = true;
      } else if (val == '=') {
        double num2 = double.tryParse(_calcDisplay) ?? 0;
        double res = 0;
        if (_operator == '+') res = _num1 + num2;
        if (_operator == '-') res = _num1 - num2;
        if (_operator == '×') res = _num1 * num2;
        if (_operator == '÷') res = num2 != 0 ? _num1 / num2 : 0;
        _calcDisplay = res.toString();
        if (_calcDisplay.endsWith('.0')) {
          _calcDisplay = _calcDisplay.substring(0, _calcDisplay.length - 2);
        }
        _operator = '';
      } else {
        if (_calcDisplay == '0' || _clearNext) {
          _calcDisplay = val;
          _clearNext = false;
        } else {
          _calcDisplay += val;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<KeyboardProvider>(context, listen: false);
    final buttons = [
      ['C', '÷', '×', '⌫'],
      ['7', '8', '9', '-'],
      ['4', '5', '6', '+'],
      ['1', '2', '3', '='],
      ['0', '.', 'إدراج النص', '']
    ];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('الآلة الحاسبة السريعة'),
          backgroundColor: AppTheme.primaryDark,
        ),
        body: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              alignment: Alignment.centerLeft,
              child: Text(_calcDisplay, style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: AppTheme.turquoiseAccent)),
            ),
            const Divider(color: Colors.white24),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(backgroundColor: AppTheme.emeraldAccent, foregroundColor: Colors.black),
                      onPressed: () {
                        provider.insertCharacter(_calcDisplay);
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.send_rounded),
                      label: const Text('إدراج النتيجة في لوحة المفاتيح'),
                    ),
                    const SizedBox(height: 12),
                    Expanded(
                      child: GridView.builder(
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 8,
                        ),
                        itemCount: 20,
                        itemBuilder: (context, index) {
                          int row = index ~/ 4;
                          int col = index % 4;
                          String btn = buttons[row][col];
                          if (btn.isEmpty) return const SizedBox();
                          return ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.primaryDark,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            onPressed: () => _onCalcBtn(btn),
                            child: Text(btn, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
