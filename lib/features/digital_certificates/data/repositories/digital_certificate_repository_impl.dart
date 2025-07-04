
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:result_dart/result_dart.dart';

import '../../../geolocation/services/geolocation_service.dart';
import '../../services/digital_certificate_service.dart';
import '../models/digital_certificate_place.dart';
import 'digital_certificate_repository.dart';


class DigitalCertificateRepositoryImpl implements DigitalCertificateRepository {
  final DigitalCertificateService _digitalCertificateService;
  final GeolocationService _geolocationService;

  DigitalCertificateRepositoryImpl({
    required DigitalCertificateService digitalCertificateService,
    required GeolocationService geolocationService,
  }) : _digitalCertificateService = digitalCertificateService,
       _geolocationService = geolocationService;

  @override
  AsyncResult<List<DigitalCertificatePlace>> getDigitalCertificatePlaces() async {
    final response = await _digitalCertificateService.getDigitalCertificatePlaces();

    if (response.isError()) {
      return Failure(Exception('Erro ao buscar etapa'));
    }

    final data = response.getOrNull();

    if (data == null) {
      return Failure(Exception('Erro ao buscar etapa'));
    }

    final userCoordinates = await _geolocationService.getUserCoordinates();

    final coordinates = userCoordinates.isError() ? null : userCoordinates.getOrNull();

    final placesWithDistance = data.map((place) {
      if (coordinates == null) {
        return {
          'place': place,
          'distance': null,
        };
      }

      final distanceInMeters = Geolocator.distanceBetween(
        coordinates.latitude, 
        coordinates.longitude, 
        place.latitude, 
        place.longitude,
      );

      return {
        'place': place,
        'distance': distanceInMeters,
      };
    }).toList();

    placesWithDistance.sort((a, b) => (a['distance'] as double).compareTo(b['distance'] as double));

    final closestPlaceId = (placesWithDistance.first['place'] as dynamic).id;

    final places = placesWithDistance.map((entry) {
      final place = entry['place'] as dynamic;
      final distance = entry['distance'] as double?;

      return DigitalCertificatePlace(
        id: place.id,
        address: '${place.address}, ${place.number} - ${place.neighborhood}, ${place.city} - ${place.state}, ${place.cep}',
        distance: _formatDistance(distance),
        isRecommended: place.id == closestPlaceId,
      );
    }).toList();

    return Success(places);
  }

  String? _formatDistance(double? meters) {
    if (meters == null) {
      return null;
    }

    if (meters < 1000) {
      return 'À ${meters.toStringAsFixed(0)}m de você';
    } else {
      final km = meters / 1000;
      return 'À ${km.toStringAsFixed(0)} km de você';
    }
  }
}
