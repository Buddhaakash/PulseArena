import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'student_profile.dart';

/// Student details are saved in this browser or on this device.
class LocalProfileStore {
  static const _key = 'student_profile_v1';

  static Future<StudentProfile> load() async {
    final preferences = await SharedPreferences.getInstance();
    final json = preferences.getString(_key);
    if (json == null) {
      return StudentProfile.fromJson({'name': 'Student'});
    }
    return StudentProfile.fromJson(jsonDecode(json) as Map<String, dynamic>);
  }

  static Future<void> save(Map<String, dynamic> profile) async {
    final preferences = await SharedPreferences.getInstance();
    final saved = await preferences.setString(_key, jsonEncode(profile));
    if (!saved) throw StateError('Could not save student details.');
  }
}
