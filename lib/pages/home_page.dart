import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/intro.dart';
import '../components/shipped_strip.dart';
import '../components/site_footer.dart';
import '../components/site_header.dart';
import '../components/source_panel.dart';
import '../components/tools_section.dart';
import '../content/source_views.dart';
import '../l10n/strings.dart';
import '../site.dart';

/// The whole site: one page, in the language of [strings].
class HomePage extends StatelessComponent {
  const HomePage({required this.strings, super.key});

  final Strings strings;

  @override
  Component build(BuildContext context) {
    return Component.fragment([
      Document.html(attributes: {'lang': strings.languageCode}),
      Document.head(
        title: strings.pageTitle,
        meta: {'description': strings.pageDescription},
        children: [
          for (final language in Strings.all)
            link(
              rel: 'alternate',
              href: '$siteUrl${language.homePath}',
              attributes: {'hreflang': language.languageCode},
            ),
          link(rel: 'alternate', href: '$siteUrl/', attributes: {'hreflang': 'x-default'}),
        ],
      ),
      SiteHeader(strings: strings),
      main_([
        // Each section is followed by its View source panel, hidden until the
        // switch in the header is on (step 4).
        Intro(strings: strings),
        SourcePanel(source: introSource, strings: strings),
        ToolsSection(strings: strings),
        SourcePanel(source: toolsSource, strings: strings),
        ShippedStrip(strings: strings),
        SourcePanel(source: shippedSource, strings: strings),
      ]),
      SiteFooter(strings: strings),
    ]);
  }
}
