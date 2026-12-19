import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/keyboard_provider.dart';
import '../core/app_theme.dart';

class ClipboardScreen extends StatelessWidget {
  const ClipboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<KeyboardProvider>(context);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('الحافظة السريعة'),
          backgroundColor: AppTheme.primaryDark,
          elevation: 0,
        ),
        body: provider.clipboard.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.assignment_outlined, size: 64, color: AppTheme.turquoiseAccent),
                    SizedBox(height: 16),
                    Text('الحافظة فارغة حالياً', style: TextStyle(color: Colors.white70, fontSize: 18)),
                  ],
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(AppTheme.pagePadding),
                itemCount: provider.clipboard.length,
                itemBuilder: (context, index) {
                  final item = provider.clipboard[index];
                  return Card(
                    color: AppTheme.primaryDark,
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTheme.cardRadius)),
                    child: ListTile(
                      title: Text(item.text, style: const TextStyle(color: Colors.white)),
                      subtitle: Text(item.timestamp.toString().substring(0, 16), style: const TextStyle(color: Colors.white38, fontSize: 12)),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent),
                        onPressed: () => provider.removeFromClipboard(item.id),
                      ),
                      onTap: () {
                        provider.insertCharacter(item.text);
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('تم إدراج النص من الحافظة')),
                        );
                      },
                    ),
                  );
                },
              ),
      ),
    );
  }
}
