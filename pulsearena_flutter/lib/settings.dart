import 'package:shared_preferences/shared_preferences.dart';

class AppSettings {
  static const _feedbackKey = 'answer_feedback_enabled';
  static bool feedbackEnabled = true;

  static Future<void> load() async {
    final preferences = await SharedPreferences.getInstance();
    feedbackEnabled = preferences.getBool(_feedbackKey) ?? true;
  }

  static Future<void> setFeedbackEnabled(bool enabled) async {
    final preferences = await SharedPreferences.getInstance();
    if (!await preferences.setBool(_feedbackKey, enabled)) {
      throw StateError('Could not save settings.');
    }
    feedbackEnabled = enabled;
  }
}
