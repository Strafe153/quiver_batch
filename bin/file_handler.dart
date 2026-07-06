import 'dart:io';
import './file_info.dart';
import './strategy/rename_strategy.dart';

class FileHandler {
  static Future<List<List<FileInfo>>> getGrouped(Directory dir, RenameStrategy strategy) async {
    final files = await _getFiles(dir);
    final renamedFiles = await files.map(strategy.rename).toList();
    final fileMap = Map<String, List<FileInfo>>();

    for (final file in renamedFiles) {
      final key = '${file.newName}${file.extension}';
      fileMap.putIfAbsent(key, () => []).add(file);
    }

    final fileGroups = fileMap.values.toList();
    _handleCollisions(fileGroups);

    return fileGroups;
  }

  static void preview(List<List<FileInfo>> fileGroups) {
    print('Preview:\n');

    for (final group in fileGroups) {
      for (final file in group) {
        print('${file.file.uri.pathSegments.last}\n→ ${file.newName}${file.extension}\n');
      }
    }
  }

  static void rename(List<List<FileInfo>> fileGroups) {
    for (final group in fileGroups) {
      for (final fileInfo in group) {
        final lastSeparatorIndex = fileInfo.file.path.lastIndexOf(Platform.pathSeparator);
        final folderPath = fileInfo.file.path.substring(0, lastSeparatorIndex + 1);
        final newName = '${folderPath}${fileInfo.newName}${fileInfo.extension}';

        fileInfo.file.rename(newName);
      }
    }
  }

  static Future<Stream<FileSystemEntity>> _getFiles(Directory dir) async {
    final Stream<FileSystemEntity> files = await dir
      .list()
      .where((f) => !f.uri.pathSegments.last.startsWith('.'));

    return files;
  }

  static void _handleCollisions(List<List<FileInfo>> fileGroups) {
    for (final group in fileGroups) {
      if (group.length > 1) {
        for (int i = 1; i < group.length; i++) {
          group[i].newName = group[i].newName + '_${i}';
        }
      }
    }
  }
}