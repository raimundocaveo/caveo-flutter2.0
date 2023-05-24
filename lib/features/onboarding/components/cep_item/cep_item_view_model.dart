import 'package:flutter/src/services/text_formatter.dart';
import 'package:flutter/src/widgets/editable_text.dart';

import 'cep_item_view.dart';

abstract class CepItemViewModelDelegate {
  void changeCepNumber(String cepNumber);
}

class CepItemViewModel extends CepItemViewModelProtocol {
  final String? errorText;
  final TextEditingController textController;
  final CepItemViewModelDelegate cepItemViewModelDelegate;
  final List<TextInputFormatter> textInputFormatter;

  CepItemViewModel({
    required this.errorText,
    required this.textController,
    required this.textInputFormatter,
    required this.cepItemViewModelDelegate,
  });

  @override
  TextEditingController get controller => textController;

  @override
  String? get inputErrorText => errorText;

  @override
  void updateAnwser(String anwser) {
    cepItemViewModelDelegate.changeCepNumber(anwser);
  }

  @override
  List<TextInputFormatter>? get inputFormatters => textInputFormatter;
}
