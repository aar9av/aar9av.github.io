class JourneyMilestone {
  const JourneyMilestone({
    required this.period,
    required this.title,
    required this.organization,
    required this.description,
    required this.isCurrent,
  });

  final String period;
  final String title;
  final String organization;
  final String description;
  final bool isCurrent;
}
