import 'package:result_dart/result_dart.dart';
import '../../domain/entities/invoice.dart';
import '../services/create_invoice_gateway.dart';
import 'create_invoice_repository.dart';

class CreateInvoiceRepositoryImpl implements CreateInvoiceRepository {
  final CreateInvoiceGateway createInvoiceGateway;
  CreateInvoiceRepositoryImpl({
    required this.createInvoiceGateway,
  });

  @override
  AsyncResult<Unit> createInvoice(
    String enterpriseDocumentNumber,
    InvoiceEntity invoice,
  ) async {
    try {
      final response = await createInvoiceGateway.createInvoice(
        CreateInvoiceGatewayInput.fromEntity(
          enterpriseDocumentNumber,
          invoice,
        ),
      );

      return response.fold(
        (success) => const Success(unit),
        (error) => Failure(error),
      );
    } on Object catch (e) {
      return Failure(Exception(e.toString()));
    }
  }
}
