import 'package:jaspr/jaspr.dart';
import 'package:portfolio/portfolio.dart';

/// What the browser compiles in place of `source_panel_io.dart` (D-15).
///
/// The real panel reads files with `dart:io`, which the browser doesn't have.
/// The barrel picks this one there, so islands can import the barrel safely.
/// It never runs: panels are written when the site is built, outside islands.
class SourcePanel extends StatelessComponent {
  const SourcePanel({required this.source, required this.strings, super.key});

  final SourceRef source;
  final Strings strings;

  @override
  Component build(BuildContext context) => const Component.fragment([]);
}
