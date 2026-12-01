@TestOn('vm')
library;

import 'dart:io';

import 'package:jaspr_test/jaspr_test.dart';

// Plan: doc/01-site-plan.md, D-15: every file imports the one barrel,
// `package:portfolio/portfolio.dart`, and code that only works where the site
// is built lives in `_io.dart` files, chosen by a conditional export.

void main() {
  final files = [
    for (final entity in Directory('lib').listSync(recursive: true))
      // Jaspr writes the `.options.dart` files itself.
      if (entity is File && entity.path.endsWith('.dart') && !entity.path.endsWith('.options.dart')) entity,
  ];

  String name(File file) => file.uri.pathSegments.last;

  test('Given the code in lib/, then no file imports another by a relative path', () {
    final relative = RegExp(r"^import '(?!package:|dart:)(?!main\.(client|server)\.options\.dart)", multiLine: true);

    final offenders = [
      for (final file in files)
        if (relative.hasMatch(file.readAsStringSync())) file.path,
    ];
    expect(offenders, isEmpty, reason: 'import package:portfolio/portfolio.dart instead');
  });

  test('Given the code in lib/, then only _io.dart files use dart:io, so the browser never compiles it', () {
    final offenders = [
      for (final file in files)
        if (file.readAsStringSync().contains("import 'dart:io'") && !name(file).endsWith('_io.dart')) file.path,
    ];
    expect(offenders, isEmpty);
  });

  test('Given the barrel, then the browser gets the _stub.dart file in place of each _io.dart file', () {
    final exports = files.map((file) => file.readAsStringSync()).join('\n');

    // The _io.dart file must be the default: Jaspr's generator follows the
    // default when it decides whose styles reach the page.
    for (final file in files.where((file) => name(file).endsWith('_io.dart'))) {
      final stub = name(file).replaceFirst('_io.dart', '_stub.dart');
      expect(exports, contains("export '${name(file)}' if (dart.library.js_interop) '$stub';"), reason: file.path);
    }
  });

  test('Given every file with @css styles, then the build includes its styles in the page', () {
    final options = File('lib/main.server.options.dart').readAsStringSync();

    for (final file in files.where((file) => file.readAsStringSync().contains('@css'))) {
      final path = file.path.replaceAll(r'\', '/').replaceFirst('lib/', '');
      expect(options, contains("'package:portfolio/$path'"), reason: '$path: run build_runner, or check its import');
    }
  });
}
