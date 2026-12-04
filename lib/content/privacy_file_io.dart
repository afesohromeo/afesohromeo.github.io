import 'dart:io';

import 'package:portfolio/portfolio.dart';

/// The site's copy of the PlusLocate privacy policy, read when the site is
/// built (D-16). The path is relative to the repository's root, where both
/// `jaspr build` and `dart test` run.
String readPrivacyPolicy() => File(privacyPolicyFile).readAsStringSync();
