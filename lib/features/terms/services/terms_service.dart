import 'package:result_dart/result_dart.dart';

import '../data/enums/terms_kind_enum.dart';
import '../data/models/get_terms_response.dart';

abstract interface class TermsService {
  AsyncResult<GetTermsResponse> getTerms();
  AsyncResult<void> acceptTerms(List<int> termIds, double latitude, double longitude);
  AsyncResult<Term> getLatestTermByKind(TermsKindEnum kind);
}
