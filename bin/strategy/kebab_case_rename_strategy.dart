import 'dart:io';
import 'rename_strategy.dart';
import '../file_info.dart';

class KebabCaseRenameStrategy extends RenameStrategy {
  FileInfo rename(FileSystemEntity file) {
    final (name, extension) = parse(file.uri.pathSegments.last);
    final words = tokenize(name);
    final newName = words.map((w) => w.toLowerCase()).join('-');

    return FileInfo(file, newName, extension);
  }
}