import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:universal_web/web.dart' as web;

import '../l10n/strings.dart';
import '../styles/theme.dart';

/// The "</> View source" switch in the header (doc/01-site-plan.md, step 4).
///
/// The panels it shows are not part of this island: they are plain HTML,
/// written by SourcePanel when the site is built. The switch only marks the
/// page with `data-view-source` on `<html>`, and the panels' CSS shows them
/// when that mark is there. One attribute, so no panel needs any code of its
/// own in the browser.
@client
class ViewSourceToggle extends StatefulComponent {
  const ViewSourceToggle({required this.languageCode, super.key});

  final String languageCode;

  @override
  State<ViewSourceToggle> createState() => _ViewSourceToggleState();

  @css
  static List<StyleRule> get styles => [
    css('.view-source-toggle', [
      css('&').styles(
        display: .inlineFlex,
        minHeight: 46.px,
        padding: .symmetric(horizontal: 16.px),
        border: .all(color: strongLineColor, width: 1.px),
        radius: .circular(999.px),
        cursor: .pointer,
        alignItems: .center,
        gap: .all(8.px),
        color: softTextColor,
        fontFamily: monoFont,
        fontSize: 13.px,
        backgroundColor: Colors.transparent,
      ),
      css('&:hover').styles(color: textColor),
      css('.code-mark').styles(color: accentColor),
      // On: outlined in gold, like the panels it shows.
      css('&[aria-pressed="true"]').styles(
        border: .all(color: accentColor, width: 1.px),
        color: accentColor,
      ),
    ]),
  ];
}

class _ViewSourceToggleState extends State<ViewSourceToggle> {
  var _on = false;

  void _toggle() {
    setState(() => _on = !_on);
    if (!kIsWeb) return;

    web.document.documentElement?.toggleAttribute('data-view-source', _on);
    // The header is at the top, and the first panel is a screen below it:
    // bring that panel into view, so the click visibly does something.
    if (_on) {
      final reduceMotion = web.window.matchMedia('(prefers-reduced-motion: reduce)').matches;
      web.document
          .querySelector('.source-view')
          ?.scrollIntoView(web.ScrollIntoViewOptions(behavior: reduceMotion ? 'auto' : 'smooth', block: 'nearest'));
    }
  }

  @override
  Component build(BuildContext context) {
    final strings = Strings.of(component.languageCode);

    // A toggle button: the label stays the same, and `aria-pressed` tells
    // screen readers whether it is on.
    return button(
      type: .button,
      classes: 'view-source-toggle',
      attributes: {'aria-pressed': '$_on'},
      onClick: _toggle,
      [
        span(classes: 'code-mark', attributes: {'aria-hidden': 'true'}, [.text('</>')]),
        .text(strings.viewSourceLabel),
      ],
    );
  }
}
