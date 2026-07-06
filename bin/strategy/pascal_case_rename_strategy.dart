import 'dart:io';
import 'rename_strategy.dart';
import '../file_info.dart';

class PascalCaseRenameStrategy extends RenameStrategy {
  FileInfo rename(FileSystemEntity file) {
    final (name, extension) = parse(file.uri.pathSegments.last);
    final words = tokenize(name);
    final List<String> formattedWords = [];

    for (final word in words) {
      final firstChar = word[0].toUpperCase();
      final rest = word.substring(1).toLowerCase();

      formattedWords.add('${firstChar}${rest}');
    }

    final newName = formattedWords.join();

    return FileInfo(file, newName, extension);
  }
}