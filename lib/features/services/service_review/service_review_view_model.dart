import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../models/client.dart';
import '../../../models/editable_form_arguments.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../shared/models/servico_model.dart';
import '../../../shared/utils/currency_format.dart';
import '../../../shared/utils/date_format_utils.dart';
import '../../../support/extensions/string_formatter.dart';
import '../../../support/styles/app_colors.dart';
import '../use_cases/create_service_use_case.dart';
import '../use_cases/edit_service_use_case.dart';
import 'service_review_view_controller.dart';

class ServiceReviewViewModel extends ServiceReviewProtocol {
  @override
  final Localization l10n;
  final EditableFormArgument<Servico> service;
  final CreateServiceUseCaseProtocol createServiceUseCase;
  final EditServiceUseCaseProtocol editServiceUseCase;
  final Servico _service;

  bool _editMode = false;
  bool _isLoading = false;

  ServiceReviewViewModel({
    required this.service,
    required this.l10n,
    required this.createServiceUseCase,
    required this.editServiceUseCase,
  }) : _service = service.value;

  @override
  bool get editMode => _editMode;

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
  String? get price {
    final value = _service.valorServico;
    if (value != null && value > 0) {
      return CurrencyFormat.money(_service.valorServico);
    }

    return null;
  }

  @override
  String? get status => _service.status;

  @override
  RoundedButton get confirmButton {
    if (service.isEditable && !_editMode) {
      return RoundedButton(
        loading: _isLoading,
        label: l10n.serviceEditInputTitle,
        flatBorderColor: AppColors.green,
        onPressed: _enterEditMode,
        flatTextColor: AppColors.green,
        flatColor: AppColors.white,
      );
    }
    return RoundedButton(
      loading: _isLoading,
      label: l10n.continueButtonRegisterInputTitle,
      onPressed: _registerService,
    );
  }

  @override
  Future<void> didTapChangeDate() async {
    final datetime = await onTapEditDate?.call();
    _service.data = datetime?.toIso8601String();
    notifyListeners();
  }

  @override
  void didChangeDescription(String description) {
    _service.descricao = description;
  }

  @override
  void didChangeObservations(String observations) {
    _service.observacoes = observations;
  }

  @override
  void didChangePatient(String patient) {
    _service.paciente = patient;
  }

  @override
  void didChangePrice(String price) {
    _service.valorServico = price.moneyToDouble();
  }

  @override
  void didTapChangeHospital() {
    final editHospital = onTapEditHospital;
    if (editHospital == null) return;

    editHospital(
      serviceArguments: service,
      onClientSelected: _updateServiceHospital,
    );
  }

  @override
  void didTapChangeColor() {
    final editColor = onTapEditColor;
    if (editColor == null) return;
    editColor(
      serviceArguments: service,
      onColorSelected: _updateServiceColor,
    );
  }

  void _updateServiceHospital(Client hospital) {
    _service.cliente = hospital;
    notifyListeners();
  }

  void _updateServiceColor(String color) {
    _service.cor = color;
    notifyListeners();
  }

  void _registerService() {
    if (_editMode) {
      _updateService();
    } else {
      _createService();
    }
  }

  void _createService() {
    _setLoading(true);
    createServiceUseCase.execute(
      service: _service,
      success: () {
        onCreationSucces?.call();
      },
      failure: (error) {
        onFailure?.call(error.description);
      },
      onComplete: () => _setLoading(false),
    );
  }

  void _enterEditMode() {
    _editMode = true;
    notifyListeners();
  }

  void _updateService() {
    _setLoading(true);
    editServiceUseCase.execute(
      service: _service,
      success: () {
        _editMode = false;
      },
      failure: (error) {
        onFailure?.call(error.description);
      },
      onComplete: () => _setLoading(false),
    );
  }

  void _setLoading(bool loadingStatus) {
    _isLoading = loadingStatus;
    notifyListeners();
  }
}
