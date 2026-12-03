@TestOn('vm')
library;

import 'package:jaspr_test/jaspr_test.dart';
import 'package:portfolio/main.server.options.dart';
import 'package:portfolio/portfolio.dart';

// Plan: doc/01-site-plan.md, step 5, item 1: a section's styles stay inside
// that section.

void main() {
  test('Given every component style on the page, then each selector starts inside a section', () {
    final global = globalStyles.map((rule) => rule.toCss()).toSet();
    final css = [
      for (final rule in defaultServerOptions.styles!())
        if (!global.contains(rule.toCss())) rule.toCss(),
    ].join('\n');

    // Each rule's selector is the text before its `{`. Jaspr adds the parent
    // selector to the first part of a comma list only, so every part is
    // checked: a bare `button` would style every button on the page.
    final selectors = RegExp(r'^\s*([^@{}\n][^{}\n]*)\{', multiLine: true)
        .allMatches(css)
        // Commas inside brackets, as in `:is(a, button)`, don't separate parts.
        .expand((match) => match[1]!.split(RegExp(r',(?![^(]*\))')))
        .map((part) => part.trim());

    expect(selectors, isNotEmpty);
    expect(selectors.where((part) => !part.startsWith('.') && !part.startsWith('html[')), isEmpty);
  });
}
