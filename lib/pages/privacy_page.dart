import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:portfolio/portfolio.dart';

/// The PlusLocate privacy policy, in the language of [strings]
/// (doc/01-site-plan.md, D-16). Google Play links here from the app's listing.
///
/// The text is PlusLocate's PRIVACY.md, read when the site is built: it is
/// written once, in the app's repository.
class PrivacyPage extends StatelessComponent {
  const PrivacyPage({required this.strings, super.key});

  final Strings strings;

  @override
  Component build(BuildContext context) {
    final policy = PrivacyPolicy.parse(readPrivacyPolicy());

    return Component.fragment([
      Document.html(attributes: {'lang': strings.languageCode}),
      Document.head(
        title: strings.privacyTitle,
        meta: {'description': strings.privacyDescription},
        children: [
          link(rel: 'canonical', href: '$siteUrl${strings.privacyPath}'),
          for (final language in Strings.all)
            link(
              rel: 'alternate',
              href: '$siteUrl${language.privacyPath}',
              attributes: {'hreflang': language.languageCode},
            ),
          link(rel: 'alternate', href: '$siteUrl${Strings.en.privacyPath}', attributes: {'hreflang': 'x-default'}),
        ],
      ),
      SiteHeader(strings: strings, pathOf: (language) => language.privacyPath, viewSource: false),
      main_([
        // The policy's own Markdown, turned into HTML when the site is built.
        article(classes: 'policy', [RawText(policy.html(strings.languageCode))]),
      ]),
      SiteFooter(strings: strings),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    // A column narrow enough to read long text comfortably.
    css('.policy', [
      css('&').styles(
        maxWidth: 760.px,
        padding: .only(top: 48.px, left: 24.px, right: 24.px, bottom: 72.px),
        margin: .symmetric(horizontal: .auto),
        color: softTextColor,
        raw: {'line-height': '1.7'},
      ),
      css('h1')
          .combine(sectionTitleStyles)
          .styles(
            margin: .only(bottom: 24.px),
            color: textColor,
          ),
      css('h2').styles(
        margin: .only(top: 44.px, bottom: 12.px),
        color: textColor,
        fontFamily: headingFont,
        fontSize: 26.px,
        fontWeight: .w700,
        lineHeight: 1.2.em,
      ),
      css('h3').styles(
        margin: .only(top: 28.px, bottom: 8.px),
        color: textColor,
        fontFamily: headingFont,
        fontSize: 19.px,
        fontWeight: .w700,
        lineHeight: 1.25.em,
      ),
      css('p').styles(margin: .only(bottom: 14.px)),
      css('ul').styles(
        padding: .only(left: 22.px),
        margin: .only(bottom: 14.px),
      ),
      css('li').styles(margin: .only(bottom: 6.px)),
      css('strong').styles(color: textColor),
      css('a').styles(color: accentColor),
    ]),
  ];
}
