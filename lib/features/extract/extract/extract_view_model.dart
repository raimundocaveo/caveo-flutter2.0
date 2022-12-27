import 'package:flutter/material.dart';

import '../../../support/extensions/double_formatter.dart';
import '../../../support/styles/application_colors.dart';
import '../models/extract.dart';
import '../models/extract_review.dart';
import '../uses_case/extract_use_case.dart';
import 'extract_view_controller.dart';

class ExtractViewModel extends ExtractProtocol {
  bool _isVisible = true;
  bool _isLoading = true;
  Extract? _extract;

  final BankDataUseCaseProtocol useCase;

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
  String get bank => _extract?.codeBank ?? '';

  @override
  String get account => _extract?.account ?? '';

  @override
  String get agency => _extract?.agency ?? '';

  @override
  String get price => '+ R\$ 6.000,00';

  @override
  String get balance => _extract?.availableBalance.toMoney() ?? '';

  @override
  String get description => 'Hospital Isaac Newton';

  @override
  Color get colorTransaction => throw UnimplementedError();

  @override
  bool get isLoading => _isLoading;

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
  void getBankExtract() {
    _changeLoadingStatus(true);
    useCase.execute(
      success: (extract) {
        _extract = extract;
        _changeLoadingStatus(false);
      },
      failure: (error) {
        print(error);
      },
    );
  }

  /// Private function
  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  @override
  List<ExtractReview> get extracts {
    return _extract?.transactions.map(
          (item) {
            return ExtractReview(
              title: item.title,
              subtitle: item.date,
              iconPath: '',
              leading: item.value.toMoney(),
            );
          },
        ).toList() ??
        [];
  }
}
