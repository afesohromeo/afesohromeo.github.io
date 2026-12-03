@TestOn('vm')
library;

import 'dart:io';

import 'package:jaspr_test/server_test.dart';
import 'package:portfolio/portfolio.dart';
import 'package:portfolio/site_document.dart';

// Plan: doc/01-site-plan.md, step 1 and D-2 (English at /, French at /fr/).

Future<DocumentResponse> _get(ServerTester tester, String path) {
  tester.pumpComponent(siteDocument());
  return tester.request(path);
}

void main() {
  for (final (path, strings) in [('/', Strings.en), ('/fr/', Strings.fr)]) {
    group('Given the page at $path', () {
      testServer('then it is in ${strings.languageCode}', (tester) async {
        final response = await _get(tester, path);

        expect(response.statusCode, 200);
        final html = response.document!.documentElement!;
        expect(html.attributes['lang'], strings.languageCode);
        expect(response.document!.querySelector('h1')!.text, contains(strings.headlineStart));
      });

      testServer('then it has a title and a description', (tester) async {
        final response = await _get(tester, path);
        final doc = response.document!;

        expect(doc.querySelector('title')!.text, strings.pageTitle);
        expect(
          doc.querySelector('meta[name="description"]')!.attributes['content'],
          strings.pageDescription,
        );
      });

      testServer('then it tells search engines where both languages are', (tester) async {
        final response = await _get(tester, path);
        final doc = response.document!;

        String? alternate(String lang) =>
            doc.querySelector('link[rel="alternate"][hreflang="$lang"]')?.attributes['href'];
        expect(alternate('en'), 'https://afesohromeo.github.io/');
        expect(alternate('fr'), 'https://afesohromeo.github.io/fr/');
        expect(alternate('x-default'), 'https://afesohromeo.github.io/');
      });

      testServer('then its browser-tab and home-screen icons are the logo files in web/', (tester) async {
        final response = await _get(tester, path);
        final doc = response.document!;

        for (final (rel, file) in [('icon', '/favicon.ico'), ('apple-touch-icon', '/apple-touch-icon.png')]) {
          expect(doc.querySelector('link[rel="$rel"]')?.attributes['href'], file);
          expect(File('web$file').existsSync(), isTrue, reason: '$file is linked but missing from web/');
        }
      });

      testServer("then the header offers EN and FR, with this page's language marked", (tester) async {
        final response = await _get(tester, path);

        final links = response.document!.querySelectorAll('.language-switch a');
        expect(links.map((link) => link.text.trim()), ['EN', 'FR']);
        expect(links.map((link) => link.attributes['href']), ['/', '/fr/']);
        expect(links.map((link) => link.attributes['aria-label']), ['English', 'Français']);
        expect(links.map((link) => link.attributes['aria-current']), [
          for (final language in Strings.all) language == strings ? 'page' : null,
        ]);
      });

      testServer('then the opening links to GitHub, in a new tab', (tester) async {
        final response = await _get(tester, path);

        final github = response.document!.querySelector('.contact a[href="https://github.com/afesohromeo"]')!;
        expect(github.text.trim(), startsWith('GitHub'));
        expect(github.attributes['target'], '_blank');
        expect(github.attributes['rel'], 'noopener');
      });

      testServer('then no word of the eyebrow or the headline breaks at its hyphen', (tester) async {
        final response = await _get(tester, path);

        var checked = 0;
        for (final (selector, text) in [
          ('.eyebrow', strings.eyebrow),
          ('h1', '${strings.headlineStart} ${strings.headlineEnd}'),
        ]) {
          final element = response.document!.querySelector(selector)!;
          final whole = element.querySelectorAll('.nowrap').map((span) => span.text.trim()).toList();
          final hyphenated = text.split(' ').where((word) => word.contains('-')).toList();
          expect(whole, containsAll(hyphenated), reason: selector);
          checked += hyphenated.length;
        }
        // Not a test that passes because there was nothing to check (the
        // French headline has no hyphen, but its eyebrow does).
        expect(checked, greaterThan(0));
      });

      testServer('then the intro line shows its points as separate, unbroken pieces', (tester) async {
        final response = await _get(tester, path);

        final points = response.document!.querySelectorAll('.lead .point');
        expect(points.map((point) => point.text.trim()), strings.introPoints);
        expect(strings.introPoints, hasLength(3));
      });

      testServer('then the headline, the contact row and the stage share one section, as separate parts', (
        tester,
      ) async {
        final response = await _get(tester, path);

        final intro = response.document!.querySelector('main > section.intro')!;
        expect(intro.querySelector('h1'), isNotNull);
        // The headline block stands alone: the contact row is a separate part.
        final headline = intro.querySelector('.intro-text')!;
        expect(headline.querySelector('.contact'), isNull);
        expect(intro.querySelector('.intro-contact .contact'), isNotNull);
        expect(intro.querySelector('.stage .project-button'), isNotNull);
        expect(intro.querySelector('#stage-heading')!.text.trim(), strings.stageHeading);
      });
    });
  }
}
