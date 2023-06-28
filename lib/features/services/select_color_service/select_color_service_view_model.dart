import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../shared/models/servico_model.dart';
import '../../../support/enums/color_bank.dart';
import 'select_color_service_view_controller.dart';

class SelectColorServiceViewModel extends SelectColorServiceProtocol {
  final bool _isLoading = true;

  final Servico service;

  @override
  final Localization l10n;

  SelectColorServiceViewModel({
    required this.service,
    required this.l10n,
  });

  @override
  List<ColorBank> get colorBank => ColorBank.values;

  @override
  bool get isLoading => _isLoading;

  @override
  didTapServiceSummary(String color) {
    service.cor = color;
    onTapServiceSummary?.call(service);
  }
}
