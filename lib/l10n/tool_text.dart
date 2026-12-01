/// The words about one developer tool, in one language.
class ToolText {
  const ToolText({required this.summary, required this.facts});

  /// What it is, in one sentence.
  final String summary;

  /// Short checkable facts, separated by " · ".
  final String facts;
}
