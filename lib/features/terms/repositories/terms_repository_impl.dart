import 'package:result_dart/result_dart.dart';

import '../../geolocation/domain/repository/get_geolocation_repository.dart';
import '../data/enums/terms_kind_enum.dart';
import '../data/models/get_terms_response.dart';
import '../services/terms_service.dart';
import 'terms_repository.dart';

class TermsRepositoryImpl implements TermsRepository {
  final TermsService _termsService;
  final GetGeolocationRepository _getGeolocationRepository;

  TermsRepositoryImpl({
    required TermsService termsService,
    required GetGeolocationRepository getGeolocationRepository,
  })  : _termsService = termsService,
        _getGeolocationRepository = getGeolocationRepository;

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
    final geolocation = await _getGeolocationRepository.getGeolocation();

    if (geolocation.isError()) {
      return Failure(Exception('Erro ao buscar geolocalização'));
    }

    final latitude = geolocation.getOrThrow().latitude;
    final longitude = geolocation.getOrThrow().longitude;

    final response =
        await _termsService.acceptTerms(termIds, latitude, longitude);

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
