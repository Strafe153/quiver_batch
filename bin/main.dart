import 'dart:io';
import './file_info.dart';
import './file_handler.dart';
import './strategy/rename_strategy.dart';
import './strategy/rename_strategy_factory.dart';

void main(List<String> args) async {
  if (args.length < 1) {
    print('Provide a directory path');
    return;
  }

  if (args.length < 2) {
    print('Provide a format');
    return;
  }

  final dir = Directory(args[0]);
  final dirExists = await dir.exists();

  if (!dirExists) {
    print("The directory doesn't exist");
    return;
  }

  final strategy = RenameStrategyFactory.get(args[1]);
  if (strategy == null) {
    print('Format not supported');
    return;
  }

  final fileGroups = await FileHandler.getGrouped(dir, strategy);
  FileHandler.preview(fileGroups);

  promptConfirmation(fileGroups);
}

void promptConfirmation(List<List<FileInfo>> fileGroups) {
  String? answer = '';

  while (answer != 'Y' && answer != 'n') {
    print('Apply? [Y/n]');
    answer = stdin.readLineSync();

    if (answer == 'Y') {
      FileHandler.rename(fileGroups);
    } else if (answer == 'n') {
      print('Cancelled');
    }
  }
}
