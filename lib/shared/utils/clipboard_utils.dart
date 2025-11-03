import 'package:flutter/services.dart';

class ClipboardUtils {
  static Future<void> copy(String text) async {
    if (text.isNotEmpty) {
      await Clipboard.setData(ClipboardData(text: text));
      return;
    } else {
      throw ('Nada a ser copiado');
    }
  }
}
