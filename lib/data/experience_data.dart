import 'package:flutter/material.dart';
import '../models/experience_model.dart';

class ExperienceData {
  ExperienceData._();

  static const String sectionHeading = "Where I've been building.";

  static const ExperienceModel fisGlobal = ExperienceModel(
    company: 'FIS Global',
    role: 'Software Developer I',
    duration: 'January 2025 – Present',
    location: 'Pune, India',
    summary:
        'Engineering and maintaining enterprise financial software systems in '
        'the .NET ecosystem—focusing on external regulatory API integrations, '
        'application security hardening, query-processing optimization, and '
        'AI-assisted developer tooling.',
    techStack: <String>[
      'C#',
      '.NET Core',
      'ASP.NET MVC',
      'Entity Framework Core',
      'LINQ',
      'RESTful APIs',
      'MySQL',
      'Caching',
      'Web Security',
      'Bruno',
    ],
    performanceHighlight: PerformanceHighlight(
      metricLabel: 'O(n²) → O(n)',
      caption:
          'Improved query-processing complexity through optimized data fetching '
          'and reduced repeated database calls.',
      beforeComplexity: 'Nested DB calls inside loops',
      afterComplexity: 'Batch fetching + in-memory filtering',
    ),
    contributions: <ContributionItem>[
      ContributionItem(
        title: 'Enterprise API Integration',
        tag: 'RESTful APIs · PPSA',
        icon: Icons.hub_rounded,
        description:
            "Integrated the core product with Canada's Public Property Security "
            'Act (PPSA) using RESTful APIs to automate user request '
            'registrations and improve the user experience.',
      ),
      ContributionItem(
        title: 'Application Security',
        tag: 'Mythos Audits · Hardening',
        icon: Icons.verified_user_rounded,
        description:
            'Resolved high-priority security issues identified during Mythos '
            'audits by implementing session data validation and fixing '
            'third-party cookie policies to help prevent unauthorized attacks.',
      ),
      ContributionItem(
        title: 'Performance Optimization',
        tag: 'O(n²) → O(n) · EF Core',
        icon: Icons.speed_rounded,
        description:
            'Improved application performance from O(n²) to O(n) by optimizing '
            'data access patterns, eliminating repeated database calls inside '
            'loops, implementing batch fetching, and using in-memory filtering.',
      ),
      ContributionItem(
        title: 'AI-Assisted Engineering',
        tag: 'Custom AI Copilots',
        icon: Icons.auto_fix_high_rounded,
        description:
            "Created custom AI copilot agents to analyze the product's "
            'codebase, validate code changes, and provide automated '
            'optimization suggestions.',
      ),
    ],
  );
}
