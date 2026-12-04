import 'package:portfolio/portfolio.dart';

class EnglishStrings extends Strings {
  const EnglishStrings();

  @override
  String get languageCode => 'en';
  @override
  String get locale => 'en_US';
  @override
  String get homePath => '/';
  @override
  String get languageName => 'English';

  @override
  String get pageTitle => 'Afesoh Romeo, Flutter developer';
  @override
  String get pageDescription =>
      'Flutter developer building mobile apps, full-stack Dart with Serverpod, '
      'and open-source tools for Flutter developers.';

  @override
  String get privacyPath => '/pluslocate/privacy/';
  @override
  String get privacyTitle => 'PlusLocate privacy policy';
  @override
  String get privacyDescription =>
      'What the PlusLocate app uses, where it goes, and the choices you have. '
      'No accounts, no ads, and your saved places stay on your phone.';

  @override
  String get eyebrow => 'Flutter developer · Mobile and full-stack Dart';
  @override
  String get headlineStart => 'I build Flutter apps,';
  @override
  String get headlineEnd => 'and open-source tools for Flutter developers.';
  @override
  List<String> get introPoints => const [
    'Production mobile apps',
    'Full-stack Dart with Serverpod',
    'AI-assisted development tooling',
  ];

  @override
  String get emailMeLabel => 'Email me';
  @override
  String get copyEmailLabel => 'Copy address';
  @override
  String get emailCopiedLabel => 'Address copied';
  @override
  String get cvLabel => 'CV';

  @override
  String get stageHeading => 'Apps I built';
  @override
  String get projectChoiceLabel => 'Choose a project';
  @override
  String get problemLabel => 'Problem';
  @override
  String get builtLabel => 'Built';
  @override
  String get resultLabel => 'Result';
  @override
  String get highlightsLabel => 'Highlights';
  @override
  String get stackLabel => 'Stack';
  @override
  String get liveLinkLabel => 'Open the live app';
  @override
  String get pauseLabel => 'Pause the slideshow';
  @override
  String get playLabel => 'Play the slideshow';
  @override
  String slideLabel(int number, int total) => 'Slide $number of $total';
  @override
  String screenAlt(String projectName, Screen screen) => switch (screen) {
    Screen.web => '$projectName on the web',
    Screen.phone => '$projectName on a phone',
  };

  @override
  String get toolsHeading => 'Tools for developers';
  @override
  String get toolsIntro => 'Projects I publish and maintain on GitHub, ready to install.';
  @override
  String get copyCommandLabel => 'Copy';
  @override
  String get commandCopiedLabel => 'Copied';

  @override
  ToolText tool(ToolId id) => switch (id) {
    ToolId.flutterBlocSkills => const ToolText(
      summary:
          'Agent skills for Flutter apps built with flutter_bloc: a feature workflow, '
          'API error handling, a Serverpod 4 backend, and code review.',
      facts: '4 skills · each tested before and after · MIT licence',
    ),
    ToolId.flutterBlocKit => const ToolText(
      summary:
          'A starter template for Flutter apps: layered architecture, flutter_bloc and '
          'Freezed, Dio or Serverpod, and written engineering standards for developers '
          'and AI agents.',
      facts: '134 tests · 51 rules · GitHub template · MIT licence',
    ),
  };

  @override
  String get shippedHeading => 'Also shipped to Google Play';
  @override
  String get builtWithLabel => 'Built with Jaspr, in Dart.';
  @override
  String get sourceLinkLabel => 'Source on GitHub';

  @override
  String get viewSourceLabel => 'View source';
  @override
  String get sourcePanelLabel => 'Code behind this section';
  @override
  String sourceLinesLabel(int first, int last) => 'lines $first–$last';

  @override
  ProjectText project(ProjectId id) => switch (id) {
    ProjectId.plotwatch => const ProjectText(
      kind: 'Full-stack Dart',
      problem: "People who fund a building project often can't visit the site.",
      built:
          'A full-stack Dart app: Flutter, Serverpod 4, PostgreSQL. Each stage '
          'is proven with verified site photos, then approved by the owner.',
      result: 'Live on the web. Built for the Serverpod hackathon from written specs, test-first.',
      highlights: [
        'Every site photo is taken in the app and checked 8 ways: on the site, real GPS, unchanged, on time.',
        'Each stage lists the evidence it needs; the owner approves it or asks for changes.',
        'Money is tracked stage by stage: released, spent, with a receipt, and what is left.',
        'Members join as owner, co-funder or site manager, each with their own rights.',
      ],
      slideCaptions: [
        'On site, the photo is taken in the app. On the web, the owner follows every stage.',
        'Each photo passes 8 checks before the owner approves the stage.',
        'Every expense is recorded with its receipt, stage by stage.',
        'The whole project at a glance, with the latest updates.',
      ],
    ),
    ProjectId.pluslocate => const ProjectText(
      kind: 'Mobile app',
      problem: 'Many places have no precise street address to share.',
      built: 'A Flutter app that finds, saves and shares any location as a Plus Code, in English and French.',
      result: 'Coming soon to Google Play.',
      highlights: [
        'Turns your position, a point on the map or a searched place into a Plus Code, ready to copy.',
        'Shares a place as a Google Maps link, on WhatsApp or as a QR code.',
        'Saves places with a name, and shares several at once in a PlusLocate file.',
        'Backs up and restores your saved places.',
      ],
      slideCaptions: [
        'A Plus Code gives an exact address to any place.',
        'Your position as a Plus Code, ready to copy, save or share.',
        'Search for a place or a Plus Code.',
        'Saved places, shared one at a time or several at once.',
      ],
    ),
  };
}
