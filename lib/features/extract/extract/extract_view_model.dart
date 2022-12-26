import 'package:flutter/material.dart';

import '../../../support/styles/application_colors.dart';
import '../uses_case/extract_use_case.dart';
import 'extract_view_controller.dart';

class ExtractViewModel extends ExtractProtocol {
  final BankDataUseCaseProtocol useCase;

  bool _isVisible = true;
  bool _isLoading = true;

  ExtractViewModel({required this.useCase});

  @override
  IconData onTapHide(bool visible) {
    if (visible) return Icons.remove_red_eye_sharp;
    return Icons.visibility_off_rounded;
  }

  @override
  bool get visible => _isVisible;

  @override
  void setVisible() {
    _isVisible = !_isVisible;
    notifyListeners();
  }

  @override
  String get bank => '001';

  @override
  String get account => '001';

  @override
  String get agency => '1181-9';

  @override
  bool get isLoading => _isLoading;

  @override
  String get date => '02 de MAR 22';

  @override
  String get price => '+ R\$ 6.000,00';

  @override
  String get balance => 'R\$ 15.235,89';

  @override
  String get description => 'Hospital Isaac Newton';

  @override
  Color get colorTransaction => throw UnimplementedError();

  @override
  List<ListTile> generateItems({String? title, String? subtitle, String? trailing}) {
    return List.generate(10, (index) {
      return ListTile(
        minLeadingWidth: 5,
        horizontalTitleGap: 8,
        title: Text(title ?? ''),
        trailing: Text('+ $trailing'),
        subtitle: Text(subtitle ?? ''),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        leading: const Icon(Icons.straight, size: 30, color: ApplicationColors.green),
      );
    }).toList();
  }

  @override
  void loading() {
    Future.delayed(const Duration(seconds: 2), () {}).then((value) {
      _isLoading = false;
      notifyListeners();
    });
  }
}
