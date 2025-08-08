import 'package:result_dart/result_dart.dart';
import '../../../../core/domain/entities/user_profile.dart';
import '../../domain/entities/invoice.dart';

abstract class CreateInvoiceRepository {
  AsyncResult<Unit> createInvoice(
    UserProfile userProfile,
    InvoiceEntity invoice,
  );
}
