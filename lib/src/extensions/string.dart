part of '../../json_dart.dart';

extension JsonStringExt on String {
  static const newLineN = '\n';
  static const newLineRN = '\r\n';

  JsonList get jsonList => jsonDecoder(this) as JsonList;

  JsonMap get jsonMap => jsonDecoder(this) as JsonMap;

  /// !) All whitespaces and newlines with edges will be removed.
  String get sjsonWithoutWrappers {
    final s = trim();
    if (s.startsWith('{')) {
      return _sjsonWithoutWrappers('{');
    }

    if (s.startsWith('[')) {
      return _sjsonWithoutWrappers('[');
    }

    if (s.startsWith('"')) {
      return _sjsonWithoutWrappers('"');
    }

    return s;
  }

  /// [beginWrapper] The first symbol of wrapped string.
  String _sjsonWithoutWrappers(String beginWrapper) {
    if (beginWrapper.isEmpty) {
      throw ArgumentError.value(
        beginWrapper,
        'beginWrapper',
        'Must not be empty.',
      );
    }

    final endWrapper = beginWrapper == '{'
        ? '}'
        : beginWrapper == '['
        ? ']'
        : beginWrapper;
    final source = trim();
    final minimumLength = beginWrapper.length + endWrapper.length;
    if (source.length < minimumLength || !source.endsWith(endWrapper)) {
      throw FormatException('Missing closing wrapper `$endWrapper`.', this);
    }

    final s = source.substring(
      beginWrapper.length,
      source.length - endWrapper.length,
    );
    final lines = const convert.LineSplitter().convert(s);
    var r = lines;
    if (lines.length >= 2) {
      // take the count of spaces from the second line
      final leadingSpaces = lines[1].length - lines[1].trimLeft().length;
      if (leadingSpaces > 0) {
        r = lines
            .map(
              (line) => line.length < leadingSpaces
                  ? line
                  : line.substring(leadingSpaces),
            )
            .toList();
      }
    }

    return r.join(newLineN).trim();
  }
}
