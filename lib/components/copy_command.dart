import 'dart:async';

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:universal_web/web.dart' as web;

import '../l10n/strings.dart';
import '../styles/theme.dart';

/// A terminal command with a Copy button (doc/01-site-plan.md, step 3).
///
/// A `@client` island, like [EmailButtons]: the button only works in the
/// browser. Unlike the email address, the command is public, so it can be a
/// parameter: parameters are written into the HTML.
@client
class CopyCommand extends StatefulComponent {
  const CopyCommand({required this.command, required this.languageCode, super.key});

  final String command;
  final String languageCode;

  @override
  State<CopyCommand> createState() => _CopyCommandState();

  @css
  static List<StyleRule> get styles => [
    css('.command-line', [
      css('&').styles(
        display: .flex,
        padding: .only(top: 6.px, bottom: 6.px, left: 14.px, right: 6.px),
        border: .all(color: lineColor, width: 1.px),
        radius: .circular(10.px),
        alignItems: .center,
        gap: .all(10.px),
        backgroundColor: groundColor,
      ),
      css('.prompt').styles(color: accentColor, fontFamily: monoFont, fontSize: 13.px),
      // A long command scrolls sideways inside the box instead of wrapping.
      css('code').styles(
        overflow: .only(x: .auto),
        flex: Flex(grow: 1),
        color: textColor,
        fontFamily: monoFont,
        fontSize: 13.px,
        whiteSpace: .noWrap,
      ),
      css('.copy-command', [
        css('&').styles(
          minWidth: 76.px,
          minHeight: 40.px,
          border: .all(color: strongLineColor, width: 1.px),
          radius: .circular(8.px),
          cursor: .pointer,
          flex: Flex(shrink: 0),
          color: textColor,
          fontFamily: bodyFont,
          fontSize: 13.px,
          fontWeight: .w600,
          backgroundColor: const Color('#161A20'),
        ),
        css('&:hover').styles(
          border: .all(color: accentColor, width: 1.px),
        ),
      ]),
    ]),
  ];
}

class _CopyCommandState extends State<CopyCommand> {
  var _copied = false;
  Timer? _resetCopied;

  @override
  void dispose() {
    _resetCopied?.cancel();
    super.dispose();
  }

  void _copy() {
    if (kIsWeb) web.window.navigator.clipboard.writeText(component.command);
    setState(() => _copied = true);
    // After a few seconds the button reads "Copy" again.
    _resetCopied?.cancel();
    if (kIsWeb) _resetCopied = Timer(const Duration(seconds: 3), () => setState(() => _copied = false));
  }

  @override
  Component build(BuildContext context) {
    final strings = Strings.of(component.languageCode);

    return div(classes: 'command-line', [
      // The prompt is decoration: it isn't part of what gets copied.
      span(classes: 'prompt', attributes: {'aria-hidden': 'true'}, [.text(r'$')]),
      code([.text(component.command)]),
      button(
        type: .button,
        classes: 'copy-command',
        onClick: _copy,
        [
          span(
            attributes: {'aria-live': 'polite'},
            [
              .text(_copied ? strings.commandCopiedLabel : strings.copyCommandLabel),
            ],
          ),
        ],
      ),
    ]);
  }
}
