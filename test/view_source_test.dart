@TestOn('vm')
library;

import 'dart:io';

import 'package:jaspr/jaspr.dart';
import 'package:jaspr_test/server_test.dart';
import 'package:portfolio/components/view_source_toggle.dart';
import 'package:portfolio/content/source_views.dart';
import 'package:portfolio/l10n/strings.dart';
import 'package:portfolio/site.dart';
import 'package:portfolio/site_document.dart';

// Plan: doc/01-site-plan.md, step 4 and D-4: a switch in the header shows,
// under each section, the real code behind it, read when the site is built.

void main() {
  for (final (path, strings) in [('/', Strings.en), ('/fr/', Strings.fr)]) {
    group('Given the page at $path', () {
      Future<DocumentResponse> get(ServerTester tester) {
        tester.pumpComponent(siteDocument());
        return tester.request(path);
      }

      testServer('then the header has the View source switch, off', (tester) async {
        final doc = (await get(tester)).document!;

        final toggle = doc.querySelector('.site-header button.view-source-toggle')!;
        expect(toggle.text.trim(), endsWith(strings.viewSourceLabel));
        expect(toggle.attributes['aria-pressed'], 'false');
      });

      testServer('then each section is followed by a panel with the code behind it', (tester) async {
        final doc = (await get(tester)).document!;

        final sections = {
          'section.intro': introSource,
          'section.tools': toolsSource,
          'section.shipped': shippedSource,
        };
        for (final MapEntry(key: selector, value: source) in sections.entries) {
          final panel = doc.querySelector(selector)!.nextElementSibling!;
          expect(panel.classes, contains('source-view'), reason: 'no panel after $selector');
          expect(panel.querySelector('figcaption')!.text, contains(strings.sourcePanelLabel));
          expect(panel.querySelector('figcaption code')!.text.trim(), source.path);
        }
      });

      testServer('then each panel shows exactly the lines of the file it names, and links to them', (tester) async {
        final doc = (await get(tester)).document!;

        final panels = doc.querySelectorAll('.source-view');
        expect(panels, hasLength(3));
        for (final panel in panels) {
          final file = panel.querySelector('figcaption code')!.text.trim();
          final link = panel.querySelector('figcaption a')!.attributes['href']!;
          final lines = RegExp(r'#L(\d+)-L(\d+)$').firstMatch(link)!;
          final (first, last) = (int.parse(lines[1]!), int.parse(lines[2]!));

          // Checked against the file itself, not against SourceExcerpt: the
          // shown code, indented back, is those very lines.
          final fileLines = File(file).readAsLinesSync().sublist(first - 1, last);
          final indent = RegExp(r'^ *').firstMatch(fileLines.first)![0]!;
          final shown = panel.querySelector('pre code')!.text.split('\n');
          expect([for (final line in shown) line.isEmpty ? '' : '$indent$line'], fileLines);
          expect(link, '$sourceUrl/blob/main/$file#L$first-L$last');
        }
      });

      testServer('then no panel ever shows the file that holds the email address (D-5)', (tester) async {
        final doc = (await get(tester)).document!;

        final files = doc.querySelectorAll('.source-view figcaption code').map((code) => code.text.trim());
        expect(files, isNot(contains('lib/components/email_buttons.dart')));
      });
    });
  }

  testComponents('Given the View source switch, when it is clicked twice, then it turns on, then off', (tester) async {
    tester.pumpComponent(const ViewSourceToggle(languageCode: 'en'));
    final toggle = find.tag('button');

    await tester.click(toggle);
    expect(_pressed(toggle), 'true');

    await tester.click(toggle);
    expect(_pressed(toggle), 'false');
  });
}

String? _pressed(Finder button) {
  final element = button.evaluate().single as DomElement;
  return element.component.attributes?['aria-pressed'];
}
