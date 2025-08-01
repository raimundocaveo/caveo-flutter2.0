import 'package:result_dart/result_dart.dart';
import '../../domain/business_payer_list.dart';

abstract class GetBusinessPayerRepository {
  AsyncResult<BusinessPayerList> getBusinessPayers();
}
