import 'package:flutter/src/services/text_formatter.dart';
import 'package:flutter/src/widgets/editable_text.dart';

import 'zip_code_item_view.dart';

abstract class ZipCodeItemViewModelDelegate {
  void updateZipCode(String zipCode);
}

class ZipCodeItemViewModel extends ZipCodeItemViewModelProtocol {
  final String? errorText;
  final TextEditingController textController;
  final ZipCodeItemViewModelDelegate zipCodeItemViewModelDelegate;
  final List<TextInputFormatter> textInputFormatter;

  ZipCodeItemViewModel({
    required this.errorText,
    required this.textController,
    required this.textInputFormatter,
    required this.zipCodeItemViewModelDelegate,
  });

  @override
  TextEditingController get controller => textController;

  @override
  String? get inputErrorText => errorText;

  @override
  void updateAnwser(String anwser) {
    zipCodeItemViewModelDelegate.updateZipCode(anwser);
  }

  @override
  List<TextInputFormatter>? get inputFormatters => textInputFormatter;
}
