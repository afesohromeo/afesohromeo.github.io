import 'package:markdown/markdown.dart' as md;

/// The site's copy of PlusLocate's PRIVACY.md, kept identical by
/// `tool/privacy/sync_privacy.dart` (doc/01-site-plan.md, D-16).
const privacyPolicyFile = 'content/pluslocate-privacy.md';

/// The PlusLocate privacy policy, one half per language.
///
/// PRIVACY.md holds the English policy, a horizontal rule (`---` on its own
/// line), then the French one. On the site each language is its own page.
class PrivacyPolicy {
  PrivacyPolicy._(this._halves);

  /// Splits [markdown] at its rule. Throws a [FormatException] when it isn't
  /// two halves, so the build stops instead of publishing half a policy.
  factory PrivacyPolicy.parse(String markdown) {
    final parts = markdown.replaceAll('\r\n', '\n').split(RegExp(r'\n---\n'));
    if (parts.length != 2) {
      throw FormatException(
        'Expected the English policy, a --- rule, then the French one; found ${parts.length} parts',
      );
    }
    final english = parts[0]
        .split('\n')
        // The pointer to the French half below: French is its own page here.
        .where((line) => !line.startsWith('*[Version française'))
        .join('\n');
    return PrivacyPolicy._({'en': _tidy(english), 'fr': _tidy(parts[1])});
  }

  final Map<String, String> _halves;

  /// The policy in the language with this code, as Markdown.
  String markdown(String languageCode) => _halves[languageCode]!;

  /// The policy in the language with this code, as HTML.
  String html(String languageCode) =>
      md.markdownToHtml(markdown(languageCode), extensionSet: md.ExtensionSet.gitHubWeb);

  /// Without blank lines at either end, and with single blank lines inside.
  static String _tidy(String text) => text.trim().replaceAll(RegExp(r'\n{3,}'), '\n\n');
}
