/// The developer tools on the page (doc/01-site-plan.md, step 3).
///
/// Language-free facts only; the words about each tool are in
/// `Strings.tool`. Every fact here can be checked in the tool's repository:
/// keep the version in step with its latest release.
library;

enum ToolId { flutterBlocSkills, flutterBlocKit }

class Tool {
  const Tool({
    required this.id,
    required this.name,
    required this.version,
    required this.command,
    required this.repoUrl,
  });

  final ToolId id;
  final String name;

  /// The latest release on GitHub.
  final String version;

  /// The command that installs or starts it, as its README gives it.
  final String command;

  final String repoUrl;
}

const tools = [
  Tool(
    id: ToolId.flutterBlocSkills,
    name: 'flutter-bloc-skills',
    version: 'v1.0.0',
    command: 'npx skills add afesohromeo/flutter-bloc-skills',
    repoUrl: 'https://github.com/afesohromeo/flutter-bloc-skills',
  ),
  Tool(
    id: ToolId.flutterBlocKit,
    name: 'flutter_bloc_kit',
    version: 'v2.1.1',
    // The README: create a repo from the template, then clone it. This gh
    // command does both.
    command: 'gh repo create my_app --template afesohromeo/flutter_bloc_kit --private --clone',
    repoUrl: 'https://github.com/afesohromeo/flutter_bloc_kit',
  ),
];
