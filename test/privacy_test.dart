@TestOn('vm')
library;

import 'dart:io';

import 'package:jaspr_test/server_test.dart';
import 'package:portfolio/portfolio.dart';
import 'package:portfolio/site_document.dart';

// Plan: PlusLocate's doc/play-launch-plan.md, step 2, and this site's D-16:
// the PlusLocate privacy policy, rendered from PlusLocate's PRIVACY.md.

void main() {
  group('Given the policy file, with English then French after a rule', () {
    const markdown = '''
# PlusLocate — Privacy Policy

*[Version française ci-dessous](#pluslocate--politique-de-confidentialité)*

**Contact:** apps@example.com

---

# PlusLocate — Politique de confidentialité

**Contact :** apps@example.com
''';

    test('then each language gets its own half', () {
      final policy = PrivacyPolicy.parse(markdown);

      expect(policy.markdown('en'), startsWith('# PlusLocate — Privacy Policy'));
      expect(policy.markdown('en'), isNot(contains('Politique')));
      expect(policy.markdown('fr'), startsWith('# PlusLocate — Politique de confidentialité'));
    });

    test('then the English half drops its link to the French half below', () {
      // On the site, French is its own page: the language switch replaces it.
      expect(PrivacyPolicy.parse(markdown).markdown('en'), isNot(contains('Version française')));
    });

    test('then each half becomes HTML', () {
      final html = PrivacyPolicy.parse(markdown).html('fr');

      // Headings get an id, so each section can be linked to.
      expect(html, contains('>PlusLocate — Politique de confidentialité</h1>'));
      expect(html, contains('<strong>Contact :</strong>'));
    });
  });

  test('Given a file without the two halves, then it fails, so the build stops', () {
    expect(() => PrivacyPolicy.parse('# Only one language'), throwsFormatException);
  });

  for (final strings in Strings.all) {
    final path = strings.privacyPath;

    group('Given the privacy page at $path', () {
      Future<DocumentResponse> get(ServerTester tester) {
        tester.pumpComponent(siteDocument());
        return tester.request(path);
      }

      testServer('then it shows the policy in ${strings.languageCode}', (tester) async {
        final response = await get(tester);
        final doc = response.document!;

        expect(response.statusCode, 200);
        expect(doc.documentElement!.attributes['lang'], strings.languageCode);
        expect(doc.querySelector('title')!.text, strings.privacyTitle);
        final policy = PrivacyPolicy.parse(File(privacyPolicyFile).readAsStringSync());
        final heading = policy.markdown(strings.languageCode).split('\n').first.substring(2);
        expect(doc.querySelector('main h1')!.text.trim(), heading);
      });

      testServer('then it names its own address, and the other language\'s', (tester) async {
        final doc = (await get(tester)).document!;

        expect(doc.querySelector('link[rel="canonical"]')!.attributes['href'], '$siteUrl$path');
        for (final other in Strings.all) {
          expect(
            doc.querySelector('link[rel="alternate"][hreflang="${other.languageCode}"]')!.attributes['href'],
            '$siteUrl${other.privacyPath}',
          );
          expect(
            doc.querySelector('.language-switch a[hreflang="${other.languageCode}"]')!.attributes['href'],
            other.privacyPath,
          );
        }
      });

      testServer('then it has no View source switch, since it has no code panels', (tester) async {
        final doc = (await get(tester)).document!;

        expect(doc.querySelector('.view-source-toggle'), isNull);
      });

      testServer('then it gives the apps contact address, and never the personal one (D-5)', (tester) async {
        final response = await get(tester);
        final body = response.body;

        expect(body, contains('afesoh.apps@gmail.com'));
        expect(body, isNot(contains('afesohromeo@')));
        // The contact address is a link here (it is public by design); no
        // other address is.
        final mailtos = response.document!.querySelectorAll('a[href^="mailto:"]').map((a) => a.attributes['href']);
        expect(mailtos, isNotEmpty);
        expect(mailtos, everyElement('mailto:afesoh.apps@gmail.com'));
      });
    });
  }

  test('Given the sitemap, then it lists every page in both languages', () {
    final sitemap = File('web/sitemap.xml').readAsStringSync();

    for (final strings in Strings.all) {
      expect(sitemap, contains('<loc>$siteUrl${strings.homePath}</loc>'));
      expect(sitemap, contains('<loc>$siteUrl${strings.privacyPath}</loc>'));
    }
  });
}
