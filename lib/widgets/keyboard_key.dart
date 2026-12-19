import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/keyboard_provider.dart';
import '../core/app_theme.dart';

class KeyboardKeyWidget extends StatelessWidget {
  final String label;
  final String? subLabel;
  final VoidCallback? onTap;
  final FlexFit flexFit;
  final Color? backgroundColor;
  final Color? textColor;

  const KeyboardKeyWidget({
    super.key,
    required this.label,
    this.subLabel,
    this.onTap,
    this.flexFit = FlexFit.tight,
    this.backgroundColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<KeyboardProvider>(context, listen: false);

    return Expanded(
      flex: flexFit == FlexFit.tight ? 1 : 0,
      child: Container(
        margin: const EdgeInsets.all(3),
        child: Material(
          color: backgroundColor ?? AppTheme.keyBgDark,
          borderRadius: BorderRadius.circular(10),
          elevation: 2,
          shadowColor: AppTheme.turquoiseAccent.withValues(alpha: 0.2),
          child: InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: () {
              if (onTap != null) {
                onTap!();
              } else {
                provider.insertCharacter(label);
              }
            },
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
              alignment: Alignment.center,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (subLabel != null)
                    Text(
                      subLabel!,
                      style: TextStyle(fontSize: 10, color: AppTheme.turquoiseAccent, height: 1),
                    ),
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: textColor ?? Colors.white,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
