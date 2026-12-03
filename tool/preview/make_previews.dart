// Makes the link preview images, web/images/preview-<language>.png
// (doc/01-site-plan.md, step 5, item 7).
//
// Run it from the repository's root after changing the headline:
//   dart run tool/preview/make_previews.dart
//
// The text comes from Strings and the colours from the theme, so the images
// say what the page says. Chrome draws each card at exactly 1200 × 630; set
// CHROME to its path if it isn't in the usual place.
import 'dart:convert';
import 'dart:io';

import 'package:portfolio/portfolio.dart';

const _width = 1200;
const _height = 630;

Future<void> main() async {
  final chrome = Platform.environment['CHROME'] ?? r'C:\Program Files\Google\Chrome\Application\chrome.exe';
  final root = Directory.current.uri;
  final work = await Directory.systemTemp.createTemp('previews');

  for (final strings in Strings.all) {
    final card = File('${work.path}/preview-${strings.languageCode}.html')
      ..writeAsStringSync(_card(strings, logo: root.resolve('web/images/logo.jpg')));
    final image = File.fromUri(root.resolve('web${previewImagePath(strings.languageCode)}'));

    final result = await Process.run(chrome, [
      '--headless=new',
      '--disable-gpu',
      '--hide-scrollbars',
      '--force-device-scale-factor=1',
      // Time for the web fonts to arrive before the picture is taken.
      '--virtual-time-budget=5000',
      '--window-size=$_width,$_height',
      '--screenshot=${image.path}',
      card.uri.toString(),
    ]);
    if (result.exitCode != 0 || !image.existsSync()) {
      stderr.writeln('Chrome failed for ${strings.languageCode}: ${result.stderr}');
      exitCode = 1;
      return;
    }
    stdout.writeln('wrote ${image.path}');
  }
  await work.delete(recursive: true);
}

/// One card: the logo and name, the eyebrow, the headline, and the address.
String _card(Strings strings, {required Uri logo}) {
  // Hyphenated words stay whole, as on the page.
  String whole(String text) => text
      .split(' ')
      .map((word) => word.contains('-') ? '<span class="nowrap">${_escape(word)}</span>' : _escape(word))
      .join(' ');

  return '''
<!doctype html>
<html lang="${strings.languageCode}">
<head>
<meta charset="utf-8">
<link rel="stylesheet" href="$fontsUrl">
<style>
  * { box-sizing: border-box; }
  html, body { margin: 0; width: ${_width}px; height: ${_height}px; overflow: hidden; }
  body {
    display: flex; flex-direction: column; justify-content: space-between;
    padding: 64px 72px;
    color: ${textColor.value}; background: ${groundColor.value};
    /* A faint glow of the accent in one corner. */
    background-image: radial-gradient(circle at 100% 0%, rgba(212, 176, 60, 0.16), transparent 55%);
    font-family: 'Inter', sans-serif;
  }
  .brand { display: flex; align-items: center; gap: 20px; font-family: 'Space Grotesk', sans-serif; font-size: 34px; font-weight: 700; }
  .brand img { width: 84px; height: 84px; border: 1px solid ${lineColor.value}; border-radius: 22px; object-fit: cover; }
  .eyebrow { margin: 0 0 20px; color: ${mutedColor.value}; font-family: 'JetBrains Mono', monospace; font-size: 22px; }
  h1 { margin: 0; max-width: 1040px; font-family: 'Space Grotesk', sans-serif; font-size: 66px; font-weight: 700; line-height: 1.04; letter-spacing: -0.03em; text-wrap: balance; }
  .accent { color: ${accentColor.value}; }
  .nowrap { white-space: nowrap; }
  .address { color: ${mutedColor.value}; font-family: 'JetBrains Mono', monospace; font-size: 22px; }
</style>
</head>
<body>
  <div class="brand"><img src="$logo" alt="">Afesoh Romeo</div>
  <div>
    <p class="eyebrow">${whole(strings.eyebrow)}</p>
    <h1>${whole(strings.headlineStart)} <span class="accent">${whole(strings.headlineEnd)}</span></h1>
  </div>
  <div class="address">${Uri.parse(siteUrl).host}</div>
</body>
</html>
''';
}

String _escape(String text) => const HtmlEscape().convert(text);
