import 'dart:io';
import '../file_info.dart';

abstract class RenameStrategy {
  FileInfo rename(FileSystemEntity file);

  (String name, String extension) parse(String name) {
    final extensionIndex = name.lastIndexOf('.');

    if (extensionIndex <= 0) {
      return (name, '');
    }

    final base = name.substring(0, extensionIndex);
    final extension = name.substring(extensionIndex);

    return (base, extension);
  }

  List<String> tokenize(String name) {
    final List<String> words = [];
    final current = StringBuffer();

    for (int i = 0; i < name.length; i++) {
      final char = name[i];
      final isSeparator = _isSeparator(char);

      if (isSeparator) {
        if (current.isNotEmpty) {
          words.add(current.toString());
          current.clear();
        }

        continue;
      }

      if (current.isNotEmpty) {
        if (_isLower(name[i - 1]) && _isUpper(char)) {
          words.add(current.toString());
          current.clear();
        }
      }

      current.write(char);
    }

    if (current.isNotEmpty) {
      words.add(current.toString());
    }

    return words;
  }

  bool _isSeparator(String char) {
    final isSeparator =
      char == '_'
      || char == '-'
      || char == '.'
      || char == ' ';

    return isSeparator;
  }

  bool _isUpper(String c) {
    final char = c.codeUnitAt(0);
    return char >= 65 && char <= 90;
  }

  bool _isLower(String c) {
    final char = c.codeUnitAt(0);
    return char >= 97 && char <= 122;
  }
}