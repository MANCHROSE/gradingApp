import 'dart:convert';

import 'package:my_gradeapp/data/mock_data.dart';
import 'package:my_gradeapp/models/user_profile.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileStorage {
  ProfileStorage._();

  static const _profileKey = 'edutrack_profile';

  static Future<UserProfile> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_profileKey);
    if (raw == null || raw.isEmpty) {
      return MockData.defaultProfile();
    }
    try {
      return UserProfile.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return MockData.defaultProfile();
    }
  }

  static Future<void> save(UserProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_profileKey, jsonEncode(profile.toJson()));
  }
}
