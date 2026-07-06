import 'dart:io';
import './rename_strategy.dart';
import '../file_info.dart';

class CamelCaseRenameStrategy extends RenameStrategy {
  FileInfo rename(FileSystemEntity file) {
    final (name, extension) = parse(file.uri.pathSegments.last);
    final words = tokenize(name);
    final List<String> formattedWords = [];

    if (words.isNotEmpty) {
      final firstWord = words[0].toLowerCase();
      formattedWords.add(firstWord);
    }

    for (int i = 1; i < words.length; i++) {
      final firstChar = words[i][0].toUpperCase();
      final rest = words[i].substring(1).toLowerCase();

      formattedWords.add('${firstChar}${rest}');
    }

    final newName = formattedWords.join();

    return FileInfo(file, newName, extension);
  }
}