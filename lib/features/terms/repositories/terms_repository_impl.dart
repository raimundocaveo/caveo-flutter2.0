import 'package:flutter/material.dart';
import 'package:result_dart/result_dart.dart';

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
    debugPrint('acceptTerms: $termIds');
    
    final geolocation = await _getGeolocationService.getGeolocation();

    debugPrint('geolocation: $geolocation');

    if (geolocation.isError()) {
      return Failure(Exception('Erro ao buscar geolocalização'));
    }

    final location = geolocation.getOrNull();

    debugPrint('geolocation: $geolocation');

    if (location == null) {
      return Failure(Exception('Erro ao buscar geolocalização'));
    }

    debugPrint('location: $location');
    
    final locationString = location.loc;

    final latitude = locationString.split(',')[0];
    
    final longitude = locationString.split(',')[1];

    debugPrint('latitude: $latitude');
    debugPrint('longitude: $longitude');
    
    final response = await _termsService.acceptTerms(termIds, double.parse(latitude), double.parse(longitude));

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
