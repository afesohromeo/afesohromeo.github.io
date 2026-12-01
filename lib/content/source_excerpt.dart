/// Where a View source panel's code comes from (doc/01-site-plan.md, D-4):
/// a file of this repository, and the first line of the declaration to show.
class SourceRef {
  const SourceRef({required this.path, required this.declaration});

  /// From the repository's root, such as `lib/components/tools_section.dart`.
  final String path;

  /// The declaration's first line as written in the file, without its
  /// indentation, such as `Component _card(Tool tool) {`.
  final String declaration;
}

/// One declaration cut from a Dart file, as View source shows it.
class SourceExcerpt {
  const SourceExcerpt({required this.code, required this.firstLine, required this.lastLine});

  /// Cuts [declaration] out of [source]: from the doc comment and annotations
  /// above it to its closing brace, with the indentation they share removed.
  ///
  /// The closing brace is the first later line holding only `}` at the
  /// declaration's own indentation, which is where `dart format` puts it.
  /// Counting braces would be fooled by the ones inside strings, such as
  /// `'${tool.name}'`.
  ///
  /// Throws an [ArgumentError] when [declaration] is not in [source] exactly
  /// once, so a renamed method stops the build instead of showing old code.
  factory SourceExcerpt.cut(String source, String declaration) {
    // `.gitattributes` keeps files at `\n`, but an editor on Windows may not.
    final lines = source.replaceAll('\r\n', '\n').split('\n');
    final starts = [
      for (var i = 0; i < lines.length; i++)
        if (lines[i].trimLeft() == declaration) i,
    ];
    if (starts.length != 1) {
      throw ArgumentError.value(declaration, 'declaration', 'is in the file ${starts.length} times, not once');
    }

    final start = starts.single;
    final indent = lines[start].substring(0, lines[start].length - declaration.length);
    final end = lines.indexWhere((line) => line == '$indent}', start);
    if (end == -1) {
      throw ArgumentError.value(declaration, 'declaration', 'has no closing brace at its indentation');
    }

    // The doc comment and annotations right above belong to the declaration.
    var first = start;
    while (first > 0 && RegExp(r'^\s*(///|@)').hasMatch(lines[first - 1])) {
      first--;
    }

    return SourceExcerpt(
      code: [
        for (final line in lines.sublist(first, end + 1))
          line.startsWith(indent) ? line.substring(indent.length) : line,
      ].join('\n'),
      firstLine: first + 1,
      lastLine: end + 1,
    );
  }

  /// The code, unindented, without a final line break.
  final String code;

  /// The line numbers in the file, counted from 1, as GitHub links them.
  final int firstLine;
  final int lastLine;
}
