import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../content/tools.dart';
import '../l10n/strings.dart';
import '../styles/theme.dart';
import 'copy_command.dart';

/// "Tools for developers": one terminal-style card per tool
/// (doc/01-site-plan.md §1 and step 3).
class ToolsSection extends StatelessComponent {
  const ToolsSection({required this.strings, super.key});

  final Strings strings;

  @override
  Component build(BuildContext context) {
    return section(
      classes: 'tools',
      attributes: {'aria-labelledby': 'tools-heading'},
      [
        div(classes: 'section-head', [
          h2(id: 'tools-heading', [.text(strings.toolsHeading)]),
          p([.text(strings.toolsIntro)]),
        ]),
        div(classes: 'tool-grid', [
          for (final tool in tools) _card(tool),
        ]),
      ],
    );
  }

  Component _card(Tool tool) {
    final text = strings.tool(tool.id);
    return article(classes: 'tool-card', [
      // The card's top bar, like a terminal window's title.
      div(classes: 'tool-bar', [
        span(attributes: {'aria-hidden': 'true'}, [.text('~/tools/${tool.name}')]),
        span(classes: 'tool-version', [.text(tool.version)]),
      ]),
      div(classes: 'tool-body', [
        h3([.text(tool.name)]),
        p(classes: 'tool-summary', [.text(text.summary)]),
        p(classes: 'tool-facts', [.text(text.facts)]),
        CopyCommand(command: tool.command, languageCode: strings.languageCode),
        a(
          href: tool.repoUrl,
          classes: 'tool-repo',
          attributes: {'target': '_blank', 'rel': 'noopener'},
          [.text('GitHub ↗')],
        ),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.tools').styles(
      maxWidth: contentWidth,
      padding: .only(top: 24.px, left: 24.px, right: 24.px, bottom: 56.px),
      margin: .symmetric(horizontal: .auto),
    ),
    css('.section-head', [
      css('&').styles(
        display: .flex,
        margin: .only(bottom: 28.px),
        flexDirection: .column,
        gap: .all(10.px),
      ),
      css('h2').styles(
        margin: .zero,
        fontFamily: headingFont,
        fontSize: 36.px,
        fontWeight: .w700,
        letterSpacing: (-0.025).em,
      ),
      css('p').styles(maxWidth: 600.px, margin: .zero, color: softTextColor),
    ]),
    css('.tool-grid').styles(
      display: .grid,
      gap: .all(20.px),
      raw: {'grid-template-columns': 'minmax(0, 1fr)'},
    ),
    css.media(MediaQuery.screen(minWidth: 900.px), [
      css('.tool-grid').styles(raw: {'grid-template-columns': 'repeat(2, minmax(0, 1fr))'}),
    ]),
    css('.tool-card', [
      css('&').styles(
        display: .flex,
        border: .all(color: strongLineColor, width: 1.px),
        radius: .circular(14.px),
        overflow: .hidden,
        flexDirection: .column,
        backgroundColor: const Color('#12151A'),
      ),
      css('.tool-bar').styles(
        display: .flex,
        padding: .symmetric(horizontal: 16.px, vertical: 10.px),
        border: .only(
          bottom: .solid(color: lineColor, width: 1.px),
        ),
        justifyContent: .spaceBetween,
        color: mutedColor,
        fontFamily: monoFont,
        fontSize: 12.px,
      ),
      css('.tool-version').styles(color: accentColor),
      css('.tool-body').styles(
        display: .flex,
        padding: .all(20.px),
        flexDirection: .column,
        gap: .all(14.px),
        flex: Flex(grow: 1),
      ),
      css('h3').styles(margin: .zero, fontFamily: headingFont, fontSize: 22.px, fontWeight: .w700),
      css('.tool-summary').styles(margin: .zero, color: softTextColor),
      css('.tool-facts').styles(margin: .zero, color: mutedColor, fontFamily: monoFont, fontSize: 12.px),
      // The link sits at the bottom, so both cards' links line up.
      css('.tool-repo', [
        css('&').styles(
          display: .inlineFlex,
          minHeight: 44.px,
          margin: .only(top: .auto),
          alignItems: .center,
          alignSelf: .start,
          color: accentColor,
          fontWeight: .w600,
          textDecoration: TextDecoration(line: .none),
        ),
        css('&:hover').styles(textDecoration: TextDecoration(line: .underline)),
      ]),
    ]),
  ];
}
