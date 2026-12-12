import 'package:flutter/material.dart';

class ProfileLink {
  const ProfileLink({
    required this.label,
    required this.url,
    this.icon = Icons.open_in_new_rounded,
  });

  final String label;
  final String url;
  final IconData icon;
}

class AchievementModel {
  const AchievementModel({
    required this.title,
    required this.subtitle,
    required this.highlights,
    required this.badgeLabel,
    required this.icon,
    this.links = const <ProfileLink>[],
  });

  final String title;
  final String subtitle;
  final List<String> highlights;
  final String badgeLabel;
  final IconData icon;
  final List<ProfileLink> links;
}

class HackathonPerson {
  const HackathonPerson({
    required this.name,
    required this.linkedInUrl,
    this.role,
  });

  final String name;
  final String linkedInUrl;
  final String? role;
}

class HackathonShowcaseModel {
  const HackathonShowcaseModel({
    required this.title,
    required this.projectName,
    required this.ministry,
    required this.badgeLabel,
    required this.paragraphs,
    required this.imageAssets,
    required this.officialWebsiteUrl,
    required this.presentationUrl,
    required this.certificateUrl,
    required this.mentors,
    required this.teamMembers,
  });

  final String title;
  final String projectName;
  final String ministry;
  final String badgeLabel;
  final List<String> paragraphs;
  final List<String> imageAssets;
  final String officialWebsiteUrl;
  final String presentationUrl;
  final String certificateUrl;
  final List<HackathonPerson> mentors;
  final List<HackathonPerson> teamMembers;
}

class CertificationModel {
  const CertificationModel({
    required this.code,
    required this.title,
    required this.issuer,
    this.verificationUrl,
  });

  final String code;
  final String title;
  final String issuer;
  final String? verificationUrl;
}
