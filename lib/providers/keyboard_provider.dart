import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/clipboard_item.dart';

enum KeyboardLayout { arabic, english, symbols, numbers }

class KeyboardProvider with ChangeNotifier {
  String _currentText = '';
  KeyboardLayout _layout = KeyboardLayout.arabic;
  bool _isSoundEnabled = true;
  bool _isVibrationEnabled = true;
  bool _isVoiceTyping = false;
  List<ClipboardItem> _clipboard = [];

  String get currentText => _currentText;
  KeyboardLayout get layout => _layout;
  bool get isSoundEnabled => _isSoundEnabled;
  bool get isVibrationEnabled => _isVibrationEnabled;
  bool get isVoiceTyping => _isVoiceTyping;
  List<ClipboardItem> get clipboard => _clipboard;

  KeyboardProvider() {
    _loadSettings();
    _loadClipboard();
  }

  void updateText(String newText) {
    _currentText = newText;
    notifyListeners();
  }

  void insertCharacter(String char) {
    _currentText += char;
    notifyListeners();
  }

  void backspace() {
    if (_currentText.isNotEmpty) {
      _currentText = _currentText.substring(0, _currentText.length - 1);
      notifyListeners();
    }
  }

  void clearText() {
    _currentText = '';
    notifyListeners();
  }

  void setLayout(KeyboardLayout layout) {
    _layout = layout;
    notifyListeners();
  }

  void toggleSound(bool value) {
    _isSoundEnabled = value;
    _saveSettings();
    notifyListeners();
  }

  void toggleVibration(bool value) {
    _isVibrationEnabled = value;
    _saveSettings();
    notifyListeners();
  }

  void toggleVoiceTyping() {
    _isVoiceTyping = !_isVoiceTyping;
    if (_isVoiceTyping) {
      _currentText += ' (جارٍ الاستماع للصوت...) ';
    }
    notifyListeners();
  }

  void addToClipboard(String text) {
    if (text.trim().isEmpty) return;
    final item = ClipboardItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: text,
      timestamp: DateTime.now(),
    );
    _clipboard.insert(0, item);
    if (_clipboard.length > 20) _clipboard.removeLast();
    _saveClipboard();
    notifyListeners();
  }

  void removeFromClipboard(String id) {
    _clipboard.removeWhere((item) => item.id == id);
    _saveClipboard();
    notifyListeners();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    _isSoundEnabled = prefs.getBool('sound') ?? true;
    _isVibrationEnabled = prefs.getBool('vibration') ?? true;
    notifyListeners();
  }

  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('sound', _isSoundEnabled);
    await prefs.setBool('vibration', _isVibrationEnabled);
  }

  Future<void> _loadClipboard() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('clipboard');
    if (data != null) {
      final List decoded = jsonDecode(data);
      _clipboard = decoded.map((e) => ClipboardItem.fromJson(e)).toList();
      notifyListeners();
    }
  }

  Future<void> _saveClipboard() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(_clipboard.map((e) => e.toJson()).toList());
    await prefs.setString('clipboard', encoded);
  }
}
