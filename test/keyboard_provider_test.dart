import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:arabic_keyboard_app/providers/keyboard_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  SharedPreferences.setMockInitialValues(<String, Object>{});
  TestWidgetsFlutterBinding.ensureInitialized();

  group('KeyboardProvider Unit Tests', () {
    test('Initial state should be empty and arabic layout', () {
      final provider = KeyboardProvider();
      expect(provider.currentText, '');
      expect(provider.layout, KeyboardLayout.arabic);
    });

    test('Insert character updates text', () {
      final provider = KeyboardProvider();
      provider.insertCharacter('أ');
      expect(provider.currentText, 'أ');
      provider.insertCharacter('ب');
      expect(provider.currentText, 'أب');
    });

    test('Backspace removes last character', () {
      final provider = KeyboardProvider();
      provider.insertCharacter('مرحباً');
      provider.backspace();
      expect(provider.currentText, 'مرحب');
    });

    test('Clear text empties text field', () {
      final provider = KeyboardProvider();
      provider.insertCharacter('اختبار');
      provider.clearText();
      expect(provider.currentText, '');
    });
  });
}
