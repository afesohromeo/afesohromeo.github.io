import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:portfolio/portfolio.dart';

/// The whole site: one page, in the language of [strings].
class HomePage extends StatelessComponent {
  const HomePage({required this.strings, super.key});

  final Strings strings;

  @override
  Component build(BuildContext context) {
    final url = '$siteUrl${strings.homePath}';

    return Component.fragment([
      Document.html(attributes: {'lang': strings.languageCode}),
      Document.head(
        title: strings.pageTitle,
        meta: {'description': strings.pageDescription, 'twitter:card': 'summary_large_image'},
        children: [
          link(rel: 'canonical', href: url),
          for (final language in Strings.all)
            link(
              rel: 'alternate',
              href: '$siteUrl${language.homePath}',
              attributes: {'hreflang': language.languageCode},
            ),
          link(rel: 'alternate', href: '$siteUrl/', attributes: {'hreflang': 'x-default'}),
          ..._linkPreview(url),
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

  /// What LinkedIn, WhatsApp and others show when this page's link is shared
  /// (Open Graph). These tags use `property`, not `name`, so they can't go in
  /// `Document.head`'s `meta` map.
  List<Component> _linkPreview(String url) {
    return [
      for (final (property, content) in [
        ('og:type', 'website'),
        ('og:site_name', 'Afesoh Romeo'),
        ('og:url', url),
        ('og:title', strings.pageTitle),
        ('og:description', strings.pageDescription),
        ('og:locale', strings.locale),
        for (final other in Strings.all)
          if (other != strings) ('og:locale:alternate', other.locale),
        ('og:image', '$siteUrl${previewImagePath(strings.languageCode)}'),
        ('og:image:width', '1200'),
        ('og:image:height', '630'),
        ('og:image:alt', 'Afesoh Romeo: ${strings.headlineStart} ${strings.headlineEnd}'),
      ])
        meta(attributes: {'property': property, 'content': content}),
    ];
  }
}
