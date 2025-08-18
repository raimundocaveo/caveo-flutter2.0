import 'package:result_dart/result_dart.dart';
import '../../../../core/domain/entities/user_profile.dart';
import '../../domain/entities/invoice.dart';
import '../services/create_invoice_gateway.dart';
import 'create_invoice_repository.dart';

class CreateInvoiceRepositoryImpl implements CreateInvoiceRepository {
  final CreateInvoiceGateway createInvoiceGateway;
  CreateInvoiceRepositoryImpl({
    required this.createInvoiceGateway,
  });

  @override
  AsyncResult<CreateInvoiceRepositoryOutput> createInvoice(
    UserProfile userProfile,
    InvoiceEntity invoice,
  ) async {
    try {
      final response = await createInvoiceGateway.createInvoice(
        CreateInvoiceGatewayInput.fromEntity(
          userProfile,
          invoice,
        ),
      );

      return response.fold(
        (success) => Success(
          CreateInvoiceRepositoryOutput(
            invoiceId: success.invoiceId,
          ),
        ),
        (error) => Failure(error),
      );
    } on Object catch (_) {
      return Failure(Exception('Erro ao emitir a nota fiscal'));
    }
  }
}
