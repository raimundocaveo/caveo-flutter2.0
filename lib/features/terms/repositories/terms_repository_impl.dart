import 'package:result_dart/result_dart.dart';

import '../data/enums/terms_kind_enum.dart';
import '../data/models/get_terms_response.dart';
import '../services/terms_service.dart';
import 'terms_repository.dart';

class TermsRepositoryImpl implements TermsRepository {
  final TermsService _termsService;

  TermsRepositoryImpl({
    required TermsService termsService,
  }) : _termsService = termsService;

  @override
  AsyncResult<GetTermsResponse> getTerms() async {
    final response = await _termsService.getTerms();

    if (response.isError()) {
      return Failure(Exception('Erro ao buscar termos'));
    }

    final data = response.getOrNull();

    if (data == null) {
      return Failure(Exception('Erro ao buscar termos'));
    }

    return Success(data);
  }

  @override
  AsyncResult<void> acceptTerms(List<int> termIds) async {
    final response = await _termsService.acceptTerms(termIds);

    if (response.isError()) {
      return Failure(Exception('Erro ao aceitar termos'));
    }

    return const Success(unit);
  }

  @override
  AsyncResult<Term> getLatestTermByKind(TermsKindEnum kind) async {
    final response = await _termsService.getLatestTermByKind(kind);

    if (response.isError()) {
      return Failure(Exception('Erro ao buscar termo'));
    }

    final data = response.getOrNull();

    if (data == null) {
      return Failure(Exception('Erro ao buscar termo'));
    }

    return Success(data);
  }
}
