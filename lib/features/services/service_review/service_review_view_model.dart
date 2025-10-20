
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../localization/localization.dart';
import '../../../models/client.dart';
import '../../../models/editable_form_arguments.dart';
import '../../../shared/models/servico_model.dart';
import '../../../shared/utils/currency_format.dart';
import '../../../shared/utils/date_format_utils.dart';
import '../../../support/extensions/string_formatter.dart';
import '../../../support/utils/event_trigger.dart';
import '../use_cases/create_service_use_case.dart';
import '../use_cases/delete_service_use_case.dart';
import '../use_cases/edit_service_use_case.dart';
import 'service_review_view_controller.dart';

class ServiceReviewViewModel extends ServiceReviewProtocol {
  @override
  final Localization l10n;
  final EditableFormArgument<Servico> service;
  final CreateServiceUseCaseProtocol createServiceUseCase;
  final EditServiceUseCaseProtocol editServiceUseCase;
  final DeleteServiceUseCaseProtocol deleteServiceUseCase;
  final Servico _service;

  bool _editMode = false;
  bool _isLoading = false;
  bool _isDeleteLoading = false;

  ServiceReviewViewModel({
    required this.service,
    required this.l10n,
    required this.createServiceUseCase,
    required this.editServiceUseCase,
    required this.deleteServiceUseCase,
  }) : _service = service.value;

  @override
  bool get isLoading => _isLoading;

  @override
  bool get isDeleteLoading => _isDeleteLoading;

  @override
  bool get isEditable => service.isEditable;

  @override
  bool get isDeletable => service.isEditable && !hasInvoice && !_editMode;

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
  bool get hasInvoice {
    return _service.status == ServicoStatus.faturado.name ||
        _service.status == ServicoStatus.faturamentoSolicitado.name;
  }

  @override
  String get statusLabel {
    if (status == ServicoStatus.previsto.name) return l10n.pending;
    if (status == ServicoStatus.naoPrestado.name) {
      return l10n.serviceNotRealizedLabel;
    }
    if (status == ServicoStatus.faturamentoSolicitado.name ||
        status == ServicoStatus.naoFaturado.name ||
        status == ServicoStatus.faturado.name) {
      return l10n.serviceRealizedLabel;
    }
    return '';
  }

  @override
  Future<void> didTapChangeDate() async {
    final datetime = await onTapEditDate?.call();
    if (datetime == null) return;
    _service.data = datetime.toIso8601String();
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

  @override
  void enableEditMode() {
    _editMode = true;
    notifyListeners();
  }

  @override
  void didTapChangeStatus(ServicoStatus status) {
    final changeStatus = onChangeStatus;
    if (changeStatus == null) return;

    changeStatus(
      status: status,
      onConfirm: () {
        _service.status = status.name;
        _updateService();
      },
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

  void _createService() {
    _setLoading(true);
    _insertEnterprise();
    _handleSchedule();
    createServiceUseCase.execute(
      service: _service,
      success: () {
        EventTrigger.triggerEvent(
          event: Event.adicionouServico,
          parameters: {'tipo_servico': _service.tipo?.description ?? ''},
        );
        onCreationSuccess?.call();
      },
      failure: (error) async {
        await Sentry.captureMessage('Erro ao criar serviço: ${error.description}');
        onFailure?.call(error.description);
      },
      onComplete: () => _setLoading(false),
    );
  }

  void _handleSchedule() {
    final date = _service.data;
    if (date == null) return;

    final isScheduled = DateTime.now().isBefore(DateTime.parse(date));
    if (isScheduled) _service.previsto = true;
  }

  void _insertEnterprise() {
    _service.empresa = enterprise;
  }

  @override
  void deleteService() {
    _setDeleteLoading(true);

    deleteServiceUseCase.execute(
      service: _service,
      success: () {
        EventTrigger.triggerEvent(
          event: Event.excluiuServico,
          parameters: {'tipo_servico': _service.tipo?.description ?? ''},
        );
        onDeleteSuccess?.call();
      },
      failure: (error) async {
        await Sentry.captureMessage('Erro ao deletar serviço: ${error.description}');
        onFailure?.call(error.description);
      },
      onComplete: () => _setDeleteLoading(false),
    );
  }

  void _updateService() {
    _setLoading(true);
    editServiceUseCase.execute(
      service: _service,
      success: () {
        EventTrigger.triggerEvent(
          event: Event.editouServico,
          parameters: {'tipo_servico': _service.tipo?.description ?? ''},
        );
        _editMode = false;
      },
      failure: (error) async {
        await Sentry.captureMessage('Erro ao editar serviço: ${error.description}');
        onFailure?.call(error.description);
      },
      onComplete: () => _setLoading(false),
    );
  }

  @override
  void registerService() {
    if (_editMode) {
      _updateService();
    } else {
      _createService();
    }
  }

  void _setLoading(bool loadingStatus) {
    _isLoading = loadingStatus;
    notifyListeners();
  }

  void _setDeleteLoading(bool loadingStatus) {
    _isDeleteLoading = loadingStatus;
    notifyListeners();
  }
}
