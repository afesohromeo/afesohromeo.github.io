import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../content/shipped_apps.dart';
import '../l10n/strings.dart';
import '../styles/theme.dart';

/// "Also shipped to Google Play": a strip of store links
/// (doc/01-site-plan.md §1). There's no employer history on purpose.
class ShippedStrip extends StatelessComponent {
  const ShippedStrip({required this.strings, super.key});

  final Strings strings;

  @override
  Component build(BuildContext context) {
    return section(
      classes: 'shipped',
      attributes: {'aria-labelledby': 'shipped-heading'},
      [
        div(classes: 'shipped-inner', [
          h2(id: 'shipped-heading', [.text(strings.shippedHeading)]),
          div(classes: 'shipped-links', [
            for (final app in shippedApps)
              a(
                href: app.playUrl,
                attributes: {'target': '_blank', 'rel': 'noopener'},
                [.text('${app.name} ↗')],
              ),
          ]),
        ]),
      ],
    );
  }

  @css
  static List<StyleRule> get styles => [
    css('.shipped').styles(
      maxWidth: contentWidth,
      padding: .only(left: 24.px, right: 24.px, bottom: 56.px),
      margin: .symmetric(horizontal: .auto),
    ),
    css('.shipped-inner', [
      css('&').styles(
        display: .flex,
        padding: .only(top: 28.px),
        border: .only(
          top: .solid(color: lineColor, width: 1.px),
        ),
        flexWrap: .wrap,
        alignItems: .center,
        gap: .all(16.px),
      ),
      // A small label, like "Selected work".
      css('h2').styles(
        margin: .only(right: 8.px),
        color: mutedColor,
        fontFamily: monoFont,
        fontSize: 12.px,
        fontWeight: .w400,
        textTransform: .upperCase,
        letterSpacing: 0.12.em,
      ),
      css('.shipped-links').styles(display: .flex, flexWrap: .wrap, gap: .all(10.px)),
      css('a', [
        css('&').styles(
          display: .inlineFlex,
          minHeight: 44.px,
          padding: .symmetric(horizontal: 16.px),
          border: .all(color: strongLineColor, width: 1.px),
          radius: .circular(999.px),
          alignItems: .center,
          color: textColor,
          fontWeight: .w500,
          textDecoration: TextDecoration(line: .none),
        ),
        css('&:hover').styles(
          border: .all(color: accentColor, width: 1.px),
        ),
      ]),
    ]),
  ];
}
