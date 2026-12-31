import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

const String _sectionOrderKey = 'profile_section_order';

Future<List<String>?> loadProfileSectionOrder() async {
  final prefs = await SharedPreferences.getInstance();
  final savedOrder = prefs.getString(_sectionOrderKey);
  if (savedOrder == null) return null;
  final List<dynamic> decoded = jsonDecode(savedOrder);
  return decoded.cast<String>();
}

Future<void> saveProfileSectionOrder(List<String> order) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString(_sectionOrderKey, jsonEncode(order));
}
