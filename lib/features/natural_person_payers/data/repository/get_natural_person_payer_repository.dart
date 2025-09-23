import 'package:result_dart/result_dart.dart';
import '../../ui/model/natural_person_payer_item.dart';

class GetNaturalPersonPayerRepositoryInput {
  String enterpriseId;
  int page;
  int pageSize;

  GetNaturalPersonPayerRepositoryInput({
    required this.enterpriseId,
    required this.page,
    required this.pageSize,
  });
}

abstract class GetNaturalPersonPayerRepository {
  AsyncResult<List<NaturalPersonPayerItem>> getPersonalPayers(
    GetNaturalPersonPayerRepositoryInput input,
  );
}
