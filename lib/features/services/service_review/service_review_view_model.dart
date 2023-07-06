import '../../../models/editable_form_arguments.dart';
import '../../../shared/models/servico_model.dart';
import '../../../shared/utils/currency_format.dart';
import '../../../shared/utils/date_format_utils.dart';
import 'service_review_view_controller.dart';

class ServiceReviewViewModel extends ServiceReviewProtocol {
  final EditableFormArgument<Servico> service;
  final Servico _service;
  ServiceReviewViewModel({required this.service}) : _service = service.value;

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
}
