import 'package:flutter/material.dart';

class StatCardData {
  final String id;
  final IconData icon;
  final String value;
  final String label;
  final String status;
  final Color color;

  const StatCardData({
    required this.id,
    required this.icon,
    required this.value,
    required this.label,
    required this.status,
    required this.color,
  });
}
