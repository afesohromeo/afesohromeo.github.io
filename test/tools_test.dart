@TestOn('vm')
library;

import 'package:jaspr/dom.dart';
import 'package:jaspr_test/server_test.dart';
import 'package:portfolio/components/copy_command.dart';
import 'package:portfolio/content/shipped_apps.dart';
import 'package:portfolio/content/tools.dart';
import 'package:portfolio/l10n/strings.dart';
import 'package:portfolio/site_document.dart';

// Plan: doc/01-site-plan.md, step 3: tools for developers, the apps shipped
// to Google Play, and the footer.

void main() {
  for (final (path, strings) in [('/', Strings.en), ('/fr/', Strings.fr)]) {
    group('Given the page at $path', () {
      Future<DocumentResponse> get(ServerTester tester) {
        tester.pumpComponent(siteDocument());
        return tester.request(path);
      }

      testServer('then the tools section has one card per tool, in order', (tester) async {
        final doc = (await get(tester)).document!;

        expect(doc.querySelector('.tools h2')!.text.trim(), strings.toolsHeading);
        final cards = doc.querySelectorAll('.tools .tool-card');
        expect(cards.map((card) => card.querySelector('h3')!.text.trim()), tools.map((tool) => tool.name));
      });

      testServer('then each card shows its version, text, command and repository', (tester) async {
        final doc = (await get(tester)).document!;
        final cards = doc.querySelectorAll('.tools .tool-card');

        for (final (card, tool) in [for (var i = 0; i < tools.length; i++) (cards[i], tools[i])]) {
          final text = strings.tool(tool.id);
          expect(card.querySelector('.tool-version')!.text.trim(), tool.version);
          expect(card.querySelector('.tool-summary')!.text.trim(), text.summary);
          expect(card.querySelector('.tool-facts')!.text.trim(), text.facts);
          expect(card.querySelector('code')!.text.trim(), tool.command);
          expect(card.querySelector('.copy-command')!.text.trim(), strings.copyCommandLabel);
          final repo = card.querySelector('a.tool-repo')!;
          expect(repo.attributes['href'], tool.repoUrl);
          expect(repo.attributes['target'], '_blank');
          expect(repo.attributes['rel'], 'noopener');
        }
      });

      testServer('then the Google Play strip links each shipped app, in a new tab', (tester) async {
        final doc = (await get(tester)).document!;

        expect(doc.querySelector('.shipped h2')!.text.trim(), strings.shippedHeading);
        final links = doc.querySelectorAll('.shipped a');
        expect(links.map((element) => element.text.trim()), shippedApps.map((app) => startsWith(app.name)));
        expect(links.map((element) => element.attributes['href']), shippedApps.map((app) => app.playUrl));
        expect(links.map((element) => element.attributes['target']), everyElement('_blank'));
      });

      testServer('then the footer has the year, how the site is built, and its source', (tester) async {
        final doc = (await get(tester)).document!;
        final footer = doc.querySelector('footer')!;

        expect(footer.text, contains('© ${DateTime.now().year} Afesoh Romeo'));
        expect(footer.text, contains(strings.builtWithLabel));
        final source = footer.querySelector('a')!;
        expect(source.attributes['href'], 'https://github.com/afesohromeo/afesohromeo.github.io');
        expect(source.text.trim(), strings.sourceLinkLabel);
      });
    });
  }

  test('Given the shipped apps, then each links to its Google Play page', () {
    for (final app in shippedApps) {
      expect(app.playUrl, startsWith('https://play.google.com/store/apps/details?id='), reason: app.name);
    }
  });

  testComponents('Given a command, when Copy is clicked, then it says it was copied', (tester) async {
    tester.pumpComponent(const CopyCommand(command: 'npx skills add example', languageCode: 'en'));

    await tester.click(find.componentWithText(button, Strings.en.copyCommandLabel));

    expect(find.text(Strings.en.commandCopiedLabel), findsOneComponent);
  });
}
