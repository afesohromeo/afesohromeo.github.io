import 'package:portfolio/portfolio.dart';

/// The projects on the stage, in the order of their buttons.
const projects = [
  Project(
    id: ProjectId.plotwatch,
    name: 'Plotwatch',
    layout: Layout.browserAndPhone,
    browserAddress: 'plotwatch.serverpod.space',
    // The free hosting on Serverpod Cloud has ended; the video shows the app.
    demoVideoUrl: 'https://www.youtube.com/watch?v=292rXL_vZCw',
    slides: [Slide('capture'), Slide('verify'), Slide('money'), Slide('overview')],
    stack: ['Flutter (Android, iOS, web)', 'Serverpod 4', 'PostgreSQL', 'Serverpod Cloud', 'GitHub Actions CI'],
  ),
  Project(
    id: ProjectId.pluslocate,
    name: 'PlusLocate',
    layout: Layout.phone,
    slides: [Slide('welcome'), Slide('map'), Slide('search'), Slide('saved')],
    stack: [
      'Flutter',
      'BLoC',
      'Clean Architecture',
      'Google Maps and Places API',
      'Hive',
      'Firebase Crashlytics',
      'Shorebird',
    ],
  ),
];

Project projectById(ProjectId id) => projects.firstWhere((project) => project.id == id);
