import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

class DocumentViewModel extends ChangeNotifier {
  late final selectFileCommand = Command0(_handleAccessFile);

  AsyncResult<File> _handleAccessFile() async {
    final result = await FilePicker.platform.pickFiles();

    if (result == null) {
      return Failure(Exception('No file selected'));
    }

    final file = File(result.files.single.path!);

    return Success(file);
  }
}
