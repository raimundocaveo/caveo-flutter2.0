import 'package:result_dart/result_dart.dart';

import '../data/enums/terms_kind_enum.dart';
import '../data/models/get_terms_response.dart';

abstract interface class TermsRepository {
  AsyncResult<GetTermsResponse> getTerms();
  AsyncResult<void> acceptTerms(List<int> termIds);
  AsyncResult<Term> getLatestTermByKind(TermsKindEnum kind);
}
