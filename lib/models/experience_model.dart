import 'package:flutter/material.dart';

class ContributionItem {
  const ContributionItem({
    required this.title,
    required this.description,
    required this.tag,
    required this.icon,
  });

  final String title;
  final String description;
  final String tag;
  final IconData icon;
}

class PerformanceHighlight {
  const PerformanceHighlight({
    required this.metricLabel,
    required this.caption,
    required this.beforeComplexity,
    required this.afterComplexity,
  });

  final String metricLabel;
  final String caption;
  final String beforeComplexity;
  final String afterComplexity;
}

class ExperienceModel {
  const ExperienceModel({
    required this.company,
    required this.role,
    required this.duration,
    required this.location,
    required this.summary,
    required this.techStack,
    required this.contributions,
    required this.performanceHighlight,
  });

  final String company;
  final String role;
  final String duration;
  final String location;
  final String summary;
  final List<String> techStack;
  final List<ContributionItem> contributions;
  final PerformanceHighlight performanceHighlight;
}
