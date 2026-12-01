import 'dart:io';

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../content/source_excerpt.dart';
import '../l10n/strings.dart';
import '../site.dart';
import '../styles/theme.dart';

/// A View source panel: the real code behind the section above it, read from
/// the repository while the site is built (doc/01-site-plan.md, step 4, D-4).
///
/// It is not `@client`, and it must never be: it reads files with `dart:io`,
/// which exists only where the site is built. The browser gets the finished
/// HTML, hidden until the View source switch marks the page (see
/// ViewSourceToggle).
class SourcePanel extends StatelessComponent {
  const SourcePanel({required this.source, required this.strings, super.key});

  final SourceRef source;
  final Strings strings;

  @override
  Component build(BuildContext context) {
    // The path is relative to the repository's root, which is where both
    // `jaspr build` and `dart test` run.
    final excerpt = SourceExcerpt.cut(File(source.path).readAsStringSync(), source.declaration);
    final lines = '#L${excerpt.firstLine}-L${excerpt.lastLine}';

    return div(classes: 'source-view', [
      figure(classes: 'source-panel', [
        figcaption([
          span(classes: 'source-label', [.text(strings.sourcePanelLabel)]),
          code([.text(source.path)]),
          a(
            href: '$sourceUrl/blob/main/${source.path}$lines',
            attributes: {'target': '_blank', 'rel': 'noopener'},
            [.text('${strings.sourceLinesLabel(excerpt.firstLine, excerpt.lastLine)} ↗')],
          ),
        ]),
        // Focusable, so a keyboard can scroll the long lines sideways.
        pre(
          attributes: {'tabindex': '0'},
          [
            code([.text(excerpt.code)]),
          ],
        ),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    // Hidden until the switch marks the page: then every panel shows at once.
    css('.source-view').styles(
      display: .none,
      maxWidth: contentWidth,
      padding: .only(left: 24.px, right: 24.px, bottom: 40.px),
      margin: .symmetric(horizontal: .auto),
    ),
    css('html[data-view-source] .source-view').styles(display: .block),
    // As in the mockup: a dashed gold edge on a ground darker than the page.
    css('.source-panel', [
      css('&').styles(
        margin: .zero,
        border: .all(style: .dashed, color: accentColor, width: 1.px),
        radius: .circular(12.px),
        overflow: .hidden,
        backgroundColor: codeGroundColor,
      ),
      css('figcaption').styles(
        display: .flex,
        padding: .symmetric(horizontal: 16.px, vertical: 10.px),
        border: .only(
          bottom: BorderSide(style: .dashed, color: lineColor, width: 1.px),
        ),
        flexWrap: .wrap,
        alignItems: .baseline,
        gap: Gap(row: 4.px, column: 12.px),
        color: mutedColor,
        fontFamily: monoFont,
        fontSize: 12.px,
      ),
      css('.source-label').styles(color: accentColor, textTransform: .upperCase, letterSpacing: 0.08.em),
      css('figcaption code').styles(color: textColor, fontFamily: monoFont),
      css('figcaption a', [
        css('&').styles(
          margin: .only(left: .auto),
          color: softTextColor,
        ),
        css('&:hover').styles(color: accentColor),
      ]),
      css('pre', [
        css('&').styles(
          padding: .all(16.px),
          margin: .zero,
          overflow: .auto,
          color: softTextColor,
          fontFamily: monoFont,
          fontSize: 13.px,
          lineHeight: 1.6.em,
        ),
        css('&:focus-visible').styles(
          outline: .new(color: accentColor, style: .solid, width: OutlineWidth(2.px), offset: (-2).px),
        ),
      ]),
      css('pre code').styles(fontFamily: monoFont),
    ]),
  ];
}
