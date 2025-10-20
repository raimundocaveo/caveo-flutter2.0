import 'package:result_dart/result_dart.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../geolocation/domain/services/get_geolocation_service.dart';
import '../data/enums/terms_kind_enum.dart';
import '../data/models/get_terms_response.dart';
import '../services/terms_service.dart';
import 'terms_repository.dart';

class TermsRepositoryImpl implements TermsRepository {
  final TermsService _termsService;
  final GetGeolocationService _getGeolocationService;

  TermsRepositoryImpl({
    required TermsService termsService,
    required GetGeolocationService getGeolocationRepository,
  })  : _termsService = termsService,
        _getGeolocationService = getGeolocationRepository;

  @override
  AsyncResult<GetTermsResponse> getTerms() async {
    final response = await _termsService.getTerms();

    if (response.isError()) {
      await Sentry.captureMessage('Erro ao buscar termos');
      return Failure(Exception('Erro ao buscar termos'));
    }

    final data = response.getOrNull();

    if (data == null) {
      await Sentry.captureMessage('Erro ao buscar termos');
      return Failure(Exception('Erro ao buscar termos'));
    }

    return Success(data);
  }

  @override
  AsyncResult<void> acceptTerms(List<int> termIds) async {
    final geolocation = await _getGeolocationService.getGeolocation();

    if (geolocation.isError()) {
      return Failure(Exception('Erro ao buscar geolocalização'));
    }

    final location = geolocation.getOrNull();

    if (location == null) {
      return Failure(Exception('Erro ao buscar geolocalização'));
    }
    
    final locationString = location.loc;

    final latitude = locationString.split(',')[0];
    
    final longitude = locationString.split(',')[1];
    
    final response = await _termsService.acceptTerms(termIds, double.parse(latitude), double.parse(longitude));

    if (response.isError()) {
      await Sentry.captureMessage('Erro ao aceitar termos');
      return Failure(Exception('Erro ao aceitar termos'));
    }

    return const Success(unit);
  }

  @override
  AsyncResult<Term> getLatestTermByKind(TermsKindEnum kind) async {
    final response = await _termsService.getLatestTermByKind(kind);

    if (response.isError()) {
      await Sentry.captureMessage('Erro ao buscar termo');
      return Failure(Exception('Erro ao buscar termo'));
    }

    final data = response.getOrNull();

    if (data == null) {
      await Sentry.captureMessage('Erro ao buscar termo');
      return Failure(Exception('Erro ao buscar termo'));
    }

    return Success(data);
  }
}
