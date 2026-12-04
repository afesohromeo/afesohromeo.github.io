// Keeps the site's copy of the PlusLocate privacy policy identical to
// PlusLocate's PRIVACY.md (doc/01-site-plan.md, D-16).
//
//   dart run tool/privacy/sync_privacy.dart          updates the copy
//   dart run tool/privacy/sync_privacy.dart --check  fails if the copy is out of date (CI)
//
// The policy is written once, in the PlusLocate repository. The site keeps a
// copy so each published version is reviewed in a pull request here.
import 'dart:convert';
import 'dart:io';

import 'package:portfolio/portfolio.dart';

const _source = 'https://raw.githubusercontent.com/afesohromeo/plus_locate/dev/PRIVACY.md';

Future<void> main(List<String> args) async {
  final check = args.contains('--check');
  final client = HttpClient();
  try {
    final response = await (await client.getUrl(Uri.parse(_source))).close();
    if (response.statusCode != HttpStatus.ok) {
      stderr.writeln('Could not download $_source: HTTP ${response.statusCode}');
      exitCode = 1;
      return;
    }
    final latest = _lf(await response.transform(utf8.decoder).join());
    // Fail early, here, if the file stops being a two-language policy.
    PrivacyPolicy.parse(latest);

    final copy = File(privacyPolicyFile);
    final current = copy.existsSync() ? _lf(copy.readAsStringSync()) : null;
    if (current == latest) {
      stdout.writeln('$privacyPolicyFile is up to date.');
    } else if (check) {
      stderr.writeln(
        '$privacyPolicyFile differs from PlusLocate\'s PRIVACY.md. '
        'Run `dart run tool/privacy/sync_privacy.dart` and review the change in a pull request.',
      );
      exitCode = 1;
    } else {
      copy
        ..parent.createSync(recursive: true)
        ..writeAsStringSync(latest);
      stdout.writeln('Updated $privacyPolicyFile.');
    }
  } finally {
    client.close();
  }
}

String _lf(String text) => text.replaceAll('\r\n', '\n');
