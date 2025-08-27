import 'package:result_dart/result_dart.dart';
import '../../../../core/domain/entities/user_profile.dart';
import '../../domain/entities/invoice.dart';

class CreateInvoiceRepositoryOutput {
  final int? invoiceId;

  CreateInvoiceRepositoryOutput({required this.invoiceId});
}

abstract class CreateInvoiceRepository {
  AsyncResult<CreateInvoiceRepositoryOutput> createInvoice(
    UserProfile userProfile,
    InvoiceEntity invoice,
  );
}
