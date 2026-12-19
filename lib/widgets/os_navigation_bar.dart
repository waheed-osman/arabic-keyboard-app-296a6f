import 'package:flutter/material.dart';
import '../core/app_theme.dart';

class OsNavigationBar extends StatelessWidget {
  const OsNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: const [
              Icon(Icons.arrow_left_rounded, color: Colors.white70, size: 28),
              SizedBox(width: 8),
              Icon(Icons.arrow_drop_down_rounded, color: Colors.white70, size: 28),
              SizedBox(width: 8),
              Icon(Icons.arrow_right_rounded, color: Colors.white70, size: 28),
            ],
          ),
          Row(
            children: const [
              Icon(Icons.menu_rounded, color: Colors.white70, size: 22),
              SizedBox(width: 24),
              Icon(Icons.circle_outlined, color: Colors.white70, size: 20),
              SizedBox(width: 24),
              Icon(Icons.arrow_back_ios_rounded, color: Colors.white70, size: 18),
            ],
          ),
        ],
      ),
    );
  }
}
