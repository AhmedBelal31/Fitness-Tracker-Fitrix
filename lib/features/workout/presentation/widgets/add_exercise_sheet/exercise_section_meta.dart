import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';

String getLocalizedSectionName(S s, String sectionName) {
  switch (sectionName.toLowerCase()) {
    case 'chest':
      return s.chest;
    case 'back':
      return s.back;
    case 'legs':
      return s.legs;
    case 'shoulders':
      return s.shoulders;
    case 'arms':
      return s.arms;
    case 'core':
      return s.core;
    default:
      return sectionName;
  }
}

IconData getSectionIcon(String name) {
  switch (name.toLowerCase()) {
    case 'chest':
      return Icons.accessibility_new;
    case 'back':
      return Icons.accessibility;
    case 'legs':
      return Icons.directions_run;
    case 'shoulders':
      return Icons.fitness_center;
    case 'arms':
      return Icons.sports_martial_arts;
    case 'core':
      return Icons.album;
    default:
      return Icons.fitness_center;
  }
}
