import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../l10n/strings.dart';
import '../styles/theme.dart';

/// The logo, the year, how the site is built, and its source
/// (doc/01-site-plan.md §1).
class SiteFooter extends StatelessComponent {
  const SiteFooter({required this.strings, super.key});

  final Strings strings;

  /// This site's own repository.
  static const sourceUrl = 'https://github.com/afesohromeo/afesohromeo.github.io';

  @override
  Component build(BuildContext context) {
    // The year when the page is built: each deploy keeps it current.
    final year = DateTime.now().year;

    return footer(classes: 'site-footer', [
      div(classes: 'footer-inner', [
        div(classes: 'footer-brand', [
          img(src: '/images/logo.jpg', alt: '', width: 32, height: 32),
          span([.text('© $year Afesoh Romeo')]),
        ]),
        span([
          .text('${strings.builtWithLabel} '),
          a(href: sourceUrl, attributes: {'target': '_blank', 'rel': 'noopener'}, [.text(strings.sourceLinkLabel)]),
        ]),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.site-footer').styles(
      border: .only(
        top: .solid(color: lineColor, width: 1.px),
      ),
    ),
    css('.footer-inner', [
      css('&').styles(
        display: .flex,
        maxWidth: contentWidth,
        padding: .symmetric(horizontal: 24.px, vertical: 28.px),
        margin: .symmetric(horizontal: .auto),
        flexWrap: .wrap,
        justifyContent: .spaceBetween,
        alignItems: .center,
        gap: .all(16.px),
        color: mutedColor,
        fontSize: 14.px,
      ),
      css('.footer-brand').styles(display: .flex, alignItems: .center, gap: .all(10.px)),
      css('img').styles(display: .block, radius: .circular(8.px)),
      css('a', [
        css('&').styles(
          color: accentColor,
          fontWeight: .w500,
          textDecoration: TextDecoration(line: .none),
        ),
        css('&:hover').styles(textDecoration: TextDecoration(line: .underline)),
      ]),
    ]),
  ];
}
