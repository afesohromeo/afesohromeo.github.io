import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:portfolio/portfolio.dart';

/// The opening: who this is, in one line (doc/01-site-plan.md §1).
///
/// It stands alone across the full width at the top of [Intro], so nothing
/// below it (such as switching projects) can move or re-wrap it.
class Hero extends StatelessComponent {
  const Hero({required this.strings, super.key});

  final Strings strings;

  @override
  Component build(BuildContext context) {
    return div(classes: 'intro-text', [
      p(classes: 'eyebrow', _wholeHyphenatedWords(strings.eyebrow)),
      h1([
        ..._wholeHyphenatedWords('${strings.headlineStart} '),
        span(classes: 'accent', _wholeHyphenatedWords(strings.headlineEnd)),
      ]),
      p(classes: 'lead', [
        for (final (index, point) in strings.introPoints.indexed) ...[
          // The dot is decoration between points; screen readers skip it.
          if (index > 0) span(classes: 'separator', attributes: {'aria-hidden': 'true'}, [.text(' · ')]),
          span(classes: 'point', [.text(point)]),
        ],
      ]),
    ]);
  }

  /// The words of [text], where a hyphenated word such as "open-source" is
  /// kept whole: browsers may otherwise break a line after its hyphen.
  static List<Component> _wholeHyphenatedWords(String text) {
    final words = text.split(' ');
    return [
      for (final (index, word) in words.indexed) ...[
        if (index > 0) .text(' '),
        if (word.contains('-')) span(classes: 'nowrap', [.text(word)]) else .text(word),
      ],
    ];
  }

  @css
  static List<StyleRule> get styles => [
    css('.intro-text', [
      css('&').styles(
        display: .flex,
        // Extra space under the intro line, on top of the grid's gap, so the
        // contact row starts a new block. It moves the contact row and the
        // device down together.
        margin: .only(bottom: 40.px),
        flexDirection: .column,
        gap: .all(28.px),
        raw: {'grid-area': 'text'},
      ),
      css('.eyebrow').styles(
        margin: .zero,
        color: mutedColor,
        fontFamily: monoFont,
        fontSize: 15.px,
        letterSpacing: 0.02.em,
      ),
      css('h1').styles(
        maxWidth: 20.em,
        margin: .zero,
        fontFamily: headingFont,
        fontWeight: .w700,
        letterSpacing: (-0.035).em,
        lineHeight: 1.02.em,
        // balance: the browser evens out the lines' lengths.
        raw: {'font-size': 'clamp(40px, 5.4vw, 68px)', 'text-wrap': 'balance'},
      ),
      css('h1 .accent').styles(color: accentColor),
      // In the eyebrow and the headline.
      css('.nowrap').styles(whiteSpace: .noWrap),
      css('.lead', [
        css('&').styles(margin: .zero, color: softTextColor, fontSize: 18.px),
        // Phones: one point per line, no dots.
        css('.point').styles(display: .block),
        css('.separator').styles(display: .none),
      ]),
    ]),
    // Wider screens: the points on a line with dots between them, and a line
    // breaks only between points.
    css.media(MediaQuery.screen(minWidth: 600.px), [
      css('.intro-text .lead .point').styles(display: .inline, whiteSpace: .noWrap),
      css('.intro-text .lead .separator').styles(display: .inline),
    ]),
  ];
}
