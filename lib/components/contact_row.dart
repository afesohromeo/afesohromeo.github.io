import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../l10n/strings.dart';
import '../site.dart';
import '../styles/theme.dart';
import 'email_buttons.dart';

/// Email, GitHub, LinkedIn and the CV, then a line (doc/01-site-plan.md §1).
/// In [Intro] it heads the left column, beside the device.
class ContactRow extends StatelessComponent {
  const ContactRow({required this.strings, super.key});

  final Strings strings;

  @override
  Component build(BuildContext context) {
    return div(classes: 'intro-contact', [
      div(classes: 'contact', [
        // An island of its own: the address is put together in the browser (D-5).
        EmailButtons(languageCode: strings.languageCode),
        a(
          href: githubUrl,
          attributes: {'target': '_blank', 'rel': 'noopener'},
          [.text('GitHub ↗')],
        ),
        a(
          href: linkedinUrl,
          attributes: {'target': '_blank', 'rel': 'noopener'},
          [.text('LinkedIn ↗')],
        ),
        a(href: cvPath, classes: 'cv', attributes: {'type': 'application/pdf'}, [.text(strings.cvLabel)]),
      ]),
      div(classes: 'divider', []),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.intro-contact', [
      css('&').styles(
        display: .flex,
        flexDirection: .column,
        gap: .all(28.px),
        raw: {'grid-area': 'contact'},
      ),
      css('.contact', [
        css('&').styles(display: .flex, flexWrap: .wrap, gap: .all(10.px)),
        css('a, button').styles(
          display: .inlineFlex,
          minHeight: 48.px,
          padding: .symmetric(horizontal: 18.px),
          border: .all(color: strongLineColor, width: 1.px),
          radius: .circular(999.px),
          alignItems: .center,
          color: textColor,
          fontFamily: bodyFont,
          fontSize: 16.px,
          fontWeight: .w500,
          textDecoration: TextDecoration(line: .none),
        ),
        css('a:hover, button:hover').styles(
          border: .all(color: accentColor, width: 1.px),
        ),
      ]),
      css('.divider').styles(height: 1.px, backgroundColor: lineColor),
    ]),
  ];
}
