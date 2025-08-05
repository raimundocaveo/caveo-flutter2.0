import 'package:result_dart/result_dart.dart';
import '../../ui/model/business_payer_item.dart';

enum PayersType {
  business('PJ'),
  personal('PF');

  final String value;
  const PayersType(this.value);
}

class GetBusinessPayerRepositoryInput {
  String enterpriseId;
  int page;
  int pageSize;

  GetBusinessPayerRepositoryInput({
    required this.enterpriseId,
    required this.page,
    required this.pageSize,
  });
}

abstract class GetBusinessPayerRepository {
  AsyncResult<List<BusinessPayerItem>> getBusinessPayers(
    GetBusinessPayerRepositoryInput input,
  );
}
