import 'package:flutter/foundation.dart';

import '../../../models/graphic.dart';
import '../../../shared/utils/date_format_utils.dart';
import '../uses_case/graphic_use_case.dart';
import 'graphic_view_controller.dart';

class GraphicViewModel extends GraphicProtocol {
  bool _isLoading = true;
  final GraphicUseCaseProtocol useCase;

  final DateTime _month = DateTime.now();
  List<Graphic> _graphicMonth;

  GraphicViewModel({@required this.useCase});

  @override
  void getInvoicing() {
    _changeLoadingStatus(true);
    onGetStartGraphicMonth?.call();
    useCase.execute(
      year: _month.year.toString(),
      month: _month.month.toString(),
      success: (graphicMonth) {
        _graphicMonth = graphicMonth;
        _changeLoadingStatus(false);

        onSuccessGraphicMonth?.call();
      },
      failure: (error) {
        _changeLoadingStatus(false);

        onFailureGraphicMonth?.call(error.description);
      },
    );
  }

  @override
  double getAmount(int index) {
    return _graphicMonth[index].amount;
  }

  @override
  String dateCurrentt() {
    return DateFormatUtils.yM(_month.toIso8601String());
  }

  @override
  void didTap() {
    getInvoicing();
  }

  @override
  bool get isLoading => _isLoading;

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }
}
