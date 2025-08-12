import 'package:result_dart/result_dart.dart';

import '../../ui/model/Personal_payer_item.dart';

class GetPersonalPayerRepositoryInput {
  String enterpriseId;
  int page;
  int pageSize;

  GetPersonalPayerRepositoryInput({
    required this.enterpriseId,
    required this.page,
    required this.pageSize,
  });
}

abstract class GetPersonalPayerRepository {
  AsyncResult<List<PersonalPayerItem>> getPersonalPayers(
    GetPersonalPayerRepositoryInput input,
  );
}
