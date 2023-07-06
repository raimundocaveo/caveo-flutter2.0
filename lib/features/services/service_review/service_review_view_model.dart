import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../models/editable_form_arguments.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../shared/models/servico_model.dart';
import '../../../shared/utils/currency_format.dart';
import '../../../shared/utils/date_format_utils.dart';
import '../../../support/styles/app_colors.dart';
import '../use_cases/create_service_use_case.dart';
import 'service_review_view_controller.dart';

class ServiceReviewViewModel extends ServiceReviewProtocol {
  @override
  final Localization l10n;
  final EditableFormArgument<Servico> service;
  final Servico _service;
  final CreateServiceUseCaseProtocol createServiceUseCase;
  ServiceReviewViewModel({
    required this.service,
    required this.l10n,
    required this.createServiceUseCase,
  }) : _service = service.value;

  @override
  String get date => DateFormatUtils.dMMMY(_service.data ?? '') ?? '';

  @override
  String get hospital => _service.cliente?.name ?? '';

  @override
  String? get serviceDescription => _service.descricao;

  @override
  String? get serviceType => _service.tipo?.description;

  @override
  String? get patient => _service.paciente;

  @override
  String? get observations => _service.observacoes;

  @override
  String? get serviceColor => _service.cor;

  @override
  String? get price => CurrencyFormat.money(_service.valorServico);

  @override
  String? get status => _service.status;

  @override
  RoundedButton get confirmButton {
    if (service.isEditable) {
      return RoundedButton(
        label: l10n.serviceEditInputTitle,
        flatBorderColor: AppColors.green,
        onPressed: _editService,
        flatTextColor: AppColors.green,
        flatColor: AppColors.white,
      );
    }
    return RoundedButton(
      label: l10n.continueButtonRegisterInputTitle,
      onPressed: _registerService,
    );
  }

  void _registerService() {
    createServiceUseCase.execute(
      service: _service,
      success: () {
        onCreationSucces?.call();
      },
      failure: (error) {
        onFailure?.call(error.description);
      },
    );
  }

  void _editService() {/* TODO: Editar servico*/}
}
