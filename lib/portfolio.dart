/// The site's one barrel (doc/01-site-plan.md, D-15): every file in `lib/`
/// imports this, never another file by a relative path.
///
/// Islands (`@client`) import it too, so everything it exports must compile in
/// the browser. Code that only works where the site is built is chosen by a
/// conditional export (see `components/components.dart`). The one exception
/// is `site_document.dart`: it needs `package:jaspr/server.dart`, so only
/// `main.server.dart` and the tests import it, by its own path.
library;

export 'app.dart';
export 'components/components.dart';
export 'content/content.dart';
export 'l10n/l10n.dart';
export 'pages/pages.dart';
export 'site.dart';
export 'styles/styles.dart';
