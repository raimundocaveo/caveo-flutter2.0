import '../../../models/editable_form_arguments.dart';
import '../../../shared/models/servico_model.dart';
import 'service_review_view_controller.dart';

class ServiceReviewViewModel extends ServiceReviewProtocol {
  final EditableFormArgument<Servico> service;

  ServiceReviewViewModel({required this.service});
}
