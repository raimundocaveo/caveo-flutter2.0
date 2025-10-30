import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';

import '../enums/file_extension_supported.dart';

typedef Failure = void Function(String error);
typedef Success = void Function(File file);

abstract class DocumentPickerProtocol {
  void getPhotoByImageSource({
    Success? success,
    Failure? failure,
    required ImageSource imageSource,
  });

  void getLocalFiles({
    Success? success,
    Failure? failure,
  });
}

class DocumentPicker extends DocumentPickerProtocol {
  @override
  void getPhotoByImageSource({
    Success? success,
    Failure? failure,
    required ImageSource imageSource,
  }) {
    ImagePicker().pickImage(source: imageSource).then((photo) {
      if (photo != null) {
        final file = File(photo.path);
        success?.call(file);
      }
    }).catchError((error) {
      failure?.call(error.message);
    });
  }

  @override
  Future<void> getLocalFiles({Success? success, Failure? failure}) async {
    try {
      final result = await FilePicker.platform.pickFiles(
        allowedExtensions: FileExtensionsSupported.listOfExtensions,
        type: FileType.custom,
      );

      if (result != null) {
        final file = File(result.files.single.path ?? '');
        success?.call(file);
      }
    } on Exception catch (error) {
      failure?.call(error.toString());
    }
  }
}
