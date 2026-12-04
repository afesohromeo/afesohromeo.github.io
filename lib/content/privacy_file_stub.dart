/// What the browser compiles in place of `privacy_file_io.dart` (D-15). The
/// policy page is written when the site is built, so this never runs.
String readPrivacyPolicy() => throw UnsupportedError('The privacy policy is read when the site is built.');
