import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';
import 'package:portfolio/portfolio.dart';

/// Every page, once per language (doc/01-site-plan.md, D-2): the home page,
/// and the PlusLocate privacy policy (D-16).
class App extends StatelessComponent {
  const App({super.key});

  @override
  Component build(BuildContext context) {
    return Router(
      routes: [
        for (final strings in Strings.all) ...[
          Route(
            path: _routePath(strings.homePath),
            builder: (context, state) => HomePage(strings: strings),
          ),
          Route(
            path: _routePath(strings.privacyPath),
            builder: (context, state) => PrivacyPage(strings: strings),
          ),
        ],
      ],
    );
  }

  /// The router rejects a trailing slash; links keep it ('/fr/'), since the
  /// static build writes each page as `<path>/index.html`.
  static String _routePath(String path) => path == '/' ? path : path.substring(0, path.length - 1);
}
