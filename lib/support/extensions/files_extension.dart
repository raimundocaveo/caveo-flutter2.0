import 'dart:convert';
import 'dart:io';

import '../enums/file_extension_supported.dart';

extension FilesExtension on File {
  String get fileExtension {
    return path.split('.').last;
  }

  String get fileToBase64 {
    final filePath = File(path);
    final bytes = filePath.readAsBytesSync();

    return base64.encode(bytes);
  }

  String get fileToBase64WithPrefix {
    return '${FileExtensionsSupported.values.byName(fileExtension).mimePrefix}$fileToBase64';
  }
}
