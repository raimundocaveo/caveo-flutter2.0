import 'package:result_dart/result_dart.dart';
import '../../ui/model/business_payer_item.dart';

enum PayerKind {
  business('PJ');

  final String value;
  const PayerKind(this.value);
}

class GetBusinessPayerListRepositoryInput {
  String enterpriseId;
  int page;
  int pageSize;
  PayerKind? payerKind;

  GetBusinessPayerListRepositoryInput({
    required this.enterpriseId,
    required this.page,
    required this.pageSize,
    this.payerKind = PayerKind.business,
  });
}

abstract class GetBusinessPayerListRepository {
  AsyncResult<List<BusinessPayerItem>> getBusinessPayers(
    GetBusinessPayerListRepositoryInput input,
  );
}
