import 'package:result_dart/result_dart.dart';
import '../../../../core/domain/entities/user_profile.dart';
import '../../domain/entities/invoice.dart';
import '../services/update_invoice_gateway.dart';
import 'update_invoice_repository.dart';

class UpdateInvoiceRepositoryImpl implements UpdateInvoiceRepository {
  final UpdateInvoiceGateway updateInvoiceGateway;
  UpdateInvoiceRepositoryImpl({
    required this.updateInvoiceGateway,
  });

  @override
  AsyncResult<Unit> updateInvoice(
    UserProfile userProfile,
    InvoiceEntity invoice,
  ) async {
    try {
      final response = await updateInvoiceGateway.updateInvoice(
        UpdateInvoiceGatewayInput.fromEntity(
          userProfile,
          invoice,
        ),
      );

      return response.fold(
        (success) => const Success(unit),
        (error) => Failure(error),
      );
    } on Object catch (_) {
      return Failure(Exception('Erro ao emitir a nota fiscal'));
    }
  }
}
