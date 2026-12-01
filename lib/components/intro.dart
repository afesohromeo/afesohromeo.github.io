import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:portfolio/portfolio.dart';

/// The first screen. On wide screens:
///
/// ```
/// text    text      the headline, alone across the full width
/// contact device    email, GitHub, LinkedIn, CV   | the selected
/// picker  device    "Selected work" and buttons   | project's
/// facts   device    problem, built, result        | device
/// ```
///
/// The device column has a fixed width, the same for every project, so
/// switching projects never moves the text beside it. On narrow screens the
/// parts stack in one column.
///
/// The parts come from separate components ([Hero], [ContactRow], and the
/// interactive [ProjectStage]), but one grid lays them out: the stage's
/// wrappers use `display: contents`, so their children land straight in this
/// grid's named areas.
class Intro extends StatelessComponent {
  const Intro({required this.strings, super.key});

  final Strings strings;

  @override
  Component build(BuildContext context) {
    return section(classes: 'intro', [
      Hero(strings: strings),
      ContactRow(strings: strings),
      ProjectStage(languageCode: strings.languageCode),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.intro').styles(
      display: .grid,
      maxWidth: contentWidth,
      padding: .only(top: 56.px, left: 24.px, right: 24.px, bottom: 16.px),
      margin: .symmetric(horizontal: .auto),
      raw: {
        'grid-template-columns': 'minmax(0, 1fr)',
        // One column: the screenshots come right after the project buttons, so
        // a phone shows the project before its text.
        'grid-template-areas': '"text" "contact" "picker" "device" "facts"',
        'row-gap': '28px',
        'column-gap': '56px',
      },
    ),
    css.media(MediaQuery.screen(minWidth: 1040.px), [
      css('.intro').styles(
        raw: {
          'grid-template-columns': 'minmax(0, 1fr) 560px',
          'grid-template-rows': 'auto auto auto 1fr',
          'grid-template-areas': '"text text" "contact device" "picker device" "facts device"',
          'row-gap': '32px',
        },
      ),
    ]),
    css.media(MediaQuery.screen(minWidth: 1440.px), [
      css('.intro').styles(raw: {'grid-template-columns': 'minmax(0, 1fr) 680px'}),
    ]),
  ];
}
