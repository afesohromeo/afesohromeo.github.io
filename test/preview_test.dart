@TestOn('vm')
library;

import 'dart:io';
import 'dart:typed_data';

import 'package:jaspr_test/server_test.dart';
import 'package:portfolio/portfolio.dart';
import 'package:portfolio/site_document.dart';

// Plan: doc/01-site-plan.md §4 (a preview image for links shared on LinkedIn
// or WhatsApp) and step 5, items 6 and 7.

void main() {
  for (final strings in Strings.all) {
    final path = strings.homePath;

    group('Given the page at $path', () {
      Future<DocumentResponse> get(ServerTester tester) {
        tester.pumpComponent(siteDocument());
        return tester.request(path);
      }

      testServer('then it names its own address as the canonical one', (tester) async {
        final head = (await get(tester)).document!.head!;

        expect(head.querySelector('link[rel="canonical"]')!.attributes['href'], '$siteUrl$path');
      });

      testServer('then a shared link shows its title, description and preview image', (tester) async {
        final head = (await get(tester)).document!.head!;
        String? property(String name) => head.querySelector('meta[property="$name"]')?.attributes['content'];

        expect(property('og:type'), 'website');
        expect(property('og:site_name'), 'Afesoh Romeo');
        expect(property('og:url'), '$siteUrl$path');
        expect(property('og:title'), strings.pageTitle);
        expect(property('og:description'), strings.pageDescription);
        expect(property('og:image'), '$siteUrl${previewImagePath(strings.languageCode)}');
        expect(property('og:image:width'), '1200');
        expect(property('og:image:height'), '630');
        expect(property('og:image:alt'), contains(strings.headlineStart));
        expect(head.querySelector('meta[name="twitter:card"]')!.attributes['content'], 'summary_large_image');
      });

      testServer('then it gives its language, and the other one', (tester) async {
        final head = (await get(tester)).document!.head!;

        expect(head.querySelector('meta[property="og:locale"]')!.attributes['content'], strings.locale);
        expect(
          head.querySelectorAll('meta[property="og:locale:alternate"]').map((meta) => meta.attributes['content']),
          [
            for (final other in Strings.all)
              if (other != strings) other.locale,
          ],
        );
      });
    });

    test('Given the ${strings.languageCode} preview image, then it is a 1200 × 630 PNG', () {
      final file = File('web${previewImagePath(strings.languageCode)}');
      expect(file.existsSync(), isTrue, reason: '${file.path} is missing');

      // A PNG starts with an 8-byte signature; its size follows in the header.
      final bytes = ByteData.sublistView(file.readAsBytesSync());
      expect(bytes.getUint32(0), 0x89504E47, reason: 'not a PNG');
      expect((bytes.getUint32(16), bytes.getUint32(20)), (1200, 630));
    });
  }
}
