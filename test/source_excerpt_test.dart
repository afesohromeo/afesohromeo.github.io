import 'package:jaspr_test/jaspr_test.dart';
import 'package:portfolio/content/source_excerpt.dart';

// Plan: doc/01-site-plan.md, D-4: View source shows the real code, cut from
// the file when the site is built.

void main() {
  const source = '''
import 'package:jaspr/jaspr.dart';

class Greeting extends StatelessComponent {
  const Greeting({super.key});

  /// Says hello.
  @override
  Component build(BuildContext context) {
    return p([.text('Hello <world> & you')]);
  }

  Component _unused() {
    return p([]);
  }
}

Component helper() {
  return div([]);
}
''';

  test('Given a method, then its excerpt runs from its comment and annotation to its closing brace, unindented', () {
    final excerpt = SourceExcerpt.cut(source, 'Component build(BuildContext context) {');

    expect(excerpt.code, '''
/// Says hello.
@override
Component build(BuildContext context) {
  return p([.text('Hello <world> & you')]);
}''');
    expect(excerpt.firstLine, 6);
    expect(excerpt.lastLine, 10);
  });

  test('Given a top-level function, then its excerpt ends at its closing brace', () {
    final excerpt = SourceExcerpt.cut(source, 'Component helper() {');

    expect(excerpt.code, 'Component helper() {\n  return div([]);\n}');
    expect((excerpt.firstLine, excerpt.lastLine), (17, 19));
  });

  test('Given a declaration that is not in the file, then it fails, so the build stops', () {
    expect(() => SourceExcerpt.cut(source, 'Component missing() {'), throwsArgumentError);
  });

  test('Given a declaration that is in the file twice, then it fails, so it never shows the wrong one', () {
    expect(() => SourceExcerpt.cut('$source\n$source', 'Component helper() {'), throwsArgumentError);
  });
}
