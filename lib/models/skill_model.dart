import 'package:flutter/material.dart';

class SkillCategoryModel {
  const SkillCategoryModel({
    required this.title,
    required this.subtitle,
    required this.skills,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final List<String> skills;
  final IconData icon;
}
