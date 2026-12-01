import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../content/project.dart';
import '../../l10n/strings.dart';
import '../../styles/theme.dart';
import 'device_frame.dart';
import 'slide_controls.dart';

/// One project: problem, what was built, result, its link, and its device.
class ProjectPanel extends StatelessComponent {
  const ProjectPanel({
    required this.project,
    required this.strings,
    required this.shown,
    required this.slide,
    required this.playing,
    required this.onShowSlide,
    required this.onTogglePlaying,
    super.key,
  });

  final Project project;
  final Strings strings;

  /// Hidden panels stay in the HTML with the `hidden` attribute.
  final bool shown;

  // The slideshow, controlled by the stage (see SlideControls).
  final int slide;
  final bool playing;
  final void Function(int slide) onShowSlide;
  final void Function() onTogglePlaying;

  @override
  Component build(BuildContext context) {
    final text = strings.project(project.id);
    final liveUrl = project.liveUrl;

    return div(
      id: 'project-${project.id.name}',
      classes: 'project-panel',
      attributes: {if (!shown) 'hidden': ''},
      [
        div(classes: 'project-text', [
          dl([
            dt([.text(strings.problemLabel)]),
            dd([.text(text.problem)]),
            dt([.text(strings.builtLabel)]),
            dd([.text(text.built)]),
            dt([.text(strings.resultLabel)]),
            dd([.text(text.result)]),
            dt([.text(strings.highlightsLabel)]),
            dd([
              ul(classes: 'highlights', [
                for (final highlight in text.highlights) li([.text(highlight)]),
              ]),
            ]),
            dt([.text(strings.stackLabel)]),
            dd([
              ul(classes: 'stack', [
                for (final technology in project.stack) li([.text(technology)]),
              ]),
            ]),
          ]),
          if (liveUrl != null)
            a(
              href: liveUrl,
              classes: 'live-link',
              attributes: {'target': '_blank', 'rel': 'noopener'},
              [.text('${strings.liveLinkLabel} ↗')],
            ),
        ]),
        div(classes: 'project-device', [
          DeviceFrame(project: project, strings: strings, slide: slide, eager: shown),
          SlideControls(
            strings: strings,
            count: project.slides.length,
            current: slide,
            playing: playing,
            onShowSlide: onShowSlide,
            onTogglePlaying: onTogglePlaying,
          ),
        ]),
      ],
    );
  }

  @css
  static List<StyleRule> get styles => [
    // Like the stage, the panel draws no box: its text goes to the Intro grid's
    // "facts" area and its device to the "device" area. A hidden panel is not
    // displayed at all, so the section is only as tall as what is shown.
    css('.project-panel', [
      css('&').styles(display: .contents),
      css('&[hidden]').styles(display: .none),
    ]),
    css('.project-text', [
      css('&').styles(
        display: .flex,
        flexDirection: .column,
        alignItems: .start,
        gap: .all(16.px),
        raw: {'grid-area': 'facts'},
      ),
      css('dl').styles(
        display: .grid,
        maxWidth: 600.px,
        margin: .zero,
        raw: {'grid-template-columns': '96px minmax(0, 1fr)', 'column-gap': '16px', 'row-gap': '12px'},
      ),
      css('dt').styles(
        padding: .only(top: 3.px),
        color: mutedColor,
        fontFamily: monoFont,
        fontSize: 12.px,
      ),
      css('dd').styles(margin: .zero, color: const Color('#DDE1E6')),
      // Highlights: a list with small gold markers.
      css('.highlights', [
        css('&').styles(
          display: .flex,
          padding: .zero,
          margin: .zero,
          flexDirection: .column,
          gap: .all(8.px),
          listStyle: .none,
        ),
        css('li').styles(
          position: .relative(),
          padding: .only(left: 18.px),
        ),
        css('li::before').styles(
          content: '',
          position: .absolute(left: .zero, top: 0.62.em),
          width: 6.px,
          height: 6.px,
          radius: .circular(999.px),
          backgroundColor: accentColor,
        ),
      ]),
      // Stack: small tags.
      css('.stack', [
        css('&').styles(
          display: .flex,
          padding: .zero,
          margin: .zero,
          flexWrap: .wrap,
          gap: .all(8.px),
          listStyle: .none,
        ),
        css('li').styles(
          padding: .symmetric(horizontal: 10.px, vertical: 4.px),
          border: .all(color: strongLineColor, width: 1.px),
          radius: .circular(6.px),
          color: softTextColor,
          fontFamily: monoFont,
          fontSize: 12.px,
        ),
      ]),
      css('.live-link', [
        css('&').styles(
          display: .inlineFlex,
          minHeight: 44.px,
          alignItems: .center,
          color: accentColor,
          fontWeight: .w600,
          textDecoration: TextDecoration(line: .none),
        ),
        css('&:hover').styles(textDecoration: TextDecoration(line: .underline)),
      ]),
    ]),
    css('.project-device').styles(alignSelf: .start, raw: {'grid-area': 'device'}),
  ];
}
