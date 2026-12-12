import '../models/project_model.dart';

class ProjectsData {
  ProjectsData._();

  static const String sectionHeading = 'Featured Projects.';
  static const String sectionSubheading =
      'Cross-platform products built for Android, Web, and Windows—combining '
      '.NET backend services, PostgreSQL, Firebase, caching, and Gemini AI.';

  static const List<ProjectModel> projects = <ProjectModel>[
    ProjectModel(
      id: 'reward-max',
      title: 'Reward Max — AI-Powered Credit Card Optimizer',
      shortTitle: 'Reward Max',
      subtitle:
          'Cross-platform fintech decision engine built with Flutter, .NET 10, Neon PostgreSQL, and Gemini AI',
      category: 'Cross-Platform (Android, Web, Windows) / Fintech / AI Integration',
      description:
          'Built a cross-platform application (Android, Web, and Windows) '
          'using Flutter where users can manage their credit cards and search '
          'for expense categories such as flight tickets or movies. The client '
          'connects to a .NET 10 backend powered by Entity Framework Core, Neon '
          'PostgreSQL, Firebase, and Google Gemini AI to evaluate platforms and '
          'suggest the optimal platform and credit card combination for '
          'maximizing rewards—with caching to reduce repeated AI calls and '
          'improve responsiveness.',
      architectureSummary:
          'Flutter cross-platform client (Android, Web, Windows) integrated '
          'with Firebase and a .NET 10 Web API backend using .NET EF Core '
          'backed by Neon PostgreSQL. A caching layer sits in front of Google '
          'Gemini AI inference to serve recurring expense queries with low latency.',
      techStack: <String>[
        '.NET 10',
        'Neon PostgreSQL',
        'Google Gemini AI',
        '.NET EF Core',
        'Firebase',
        'Caching',
        'Flutter',
      ],
      features: <String>[
        'Cross-platform: Android, Web & Windows',
        'AI-powered expense recommendations',
        'Credit card reward optimization',
        '.NET 10 & EF Core backend API',
        'Neon PostgreSQL persistence',
        'Caching & Firebase integration',
      ],
      engineeringHighlights: <String>[
        'Single Flutter codebase targeting Android, Web, and Windows.',
        'Backend caching cuts redundant Google Gemini AI calls for recurring expense lookups.',
        'Powered by .NET 10, .NET EF Core, and Neon PostgreSQL for structured persistence.',
      ],
      mockupType: ProjectMockupType.rewardMax,
      screenshotAssets: <String>[
        'assets/images/projects/reward_max_1.png',
        'assets/images/projects/reward_max_2.png',
        'assets/images/projects/reward_max_3.png',
      ],
      githubUrl: 'https://github.com/aar9av/Reward-Max-Backend',
      liveDemoUrl: 'https://aar9av.github.io/reward-max/',
    ),
    ProjectModel(
      id: 'sicilian-defence',
      title: 'Sicilian Defence — Interactive Chess Game',
      shortTitle: 'Sicilian Defence',
      subtitle:
          'Cross-platform chess rules engine (Android, Web, Windows) with Gemini AI opponent',
      category: 'Cross-Platform (Android, Web, Windows) / Game Development / AI',
      description:
          'Built a cross-platform chess application for Android, Web, and '
          'Windows that allows users to play local two-player matches or '
          'single-player matches against an AI powered by Google Gemini. '
          'Implemented the complete chess game logic and rules from scratch.',
      architectureSummary:
          'Flutter & Dart cross-platform client (Android, Web, Windows) '
          'featuring a custom-built chess rules engine handling board '
          'representation, move legality, castling, pawn promotion, and '
          'checkmate detection alongside a Google Gemini AI move evaluation pipeline.',
      techStack: <String>[
        'Flutter',
        'Dart',
        'Google Gemini AI',
      ],
      features: <String>[
        'Cross-platform: Android, Web & Windows',
        'Local two-player mode',
        'AI-powered single-player mode',
        'Chess rules and move validation',
        'Castling & pawn promotion',
        'Checkmate detection',
        'Real-time valid move highlighting',
      ],
      engineeringHighlights: <String>[
        'Complete chess move validation, check/checkmate detection, castling, and promotion implemented from scratch.',
        'Real-time legal move highlighting improves board clarity across mobile, web, and desktop.',
        'Supports both local two-player sessions and Gemini AI single-player matches.',
      ],
      mockupType: ProjectMockupType.sicilianDefence,
      screenshotAssets: <String>[
        'assets/images/projects/sicilian_defence_1.png',
        'assets/images/projects/sicilian_defence_2.png',
        'assets/images/projects/sicilian_defence_3.png',
      ],
      githubUrl: 'https://github.com/aar9av/sicilian-defence',
      liveDemoUrl: 'https://aar9av.github.io/sicilian-defence/',
    ),
  ];
}
