import 'package:result_dart/result_dart.dart';
import '../../../../core/domain/entities/user_profile.dart';
import '../../ui/model/invoice_detail.dart';
import '../mappers/invoice_detail_mapper.dart';
import '../services/get_invoice_gateway.dart';
import 'get_invoice_repository.dart';

class GetInvoiceRepositoryImpl implements GetInvoiceRepository {
  final GetInvoiceGateway _invoiceGateway;
  final UserProfile userProfile;

  GetInvoiceRepositoryImpl({
    required GetInvoiceGateway gateway,
    required this.userProfile,
  }) : _invoiceGateway = gateway;

  @override
  AsyncResult<InvoiceDetail> getInvoiceById(String invoiceId) async {
    final response = await _invoiceGateway.getInvoice(invoiceId);

    if (response.isError()) {
      return Failure(
        response.exceptionOrNull() ?? Exception('Erro ao buscar nota fiscal'),
      );
    }

    final invoice = response.getOrNull();

    if (invoice == null) {
      return Failure(
        Exception('Nota fiscal não encontrada'),
      );
    }

    return Success(invoice.toListItem(userProfile));
  }
}
