import 'dart:io';

class FileInfo {
  FileSystemEntity file;
  String newName;
  String extension;

  FileInfo(this.file, this.newName, this.extension);
}