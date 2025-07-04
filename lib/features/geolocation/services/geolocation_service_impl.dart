import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../support/extensions/async_result_exception.dart';
import '../data/models/user_coordinates.dart';
import 'geolocation_service.dart';

class GeolocationServiceImpl implements GeolocationService {
  @override
  AsyncResult<UserCoordinates> getUserCoordinates() async {
    try {
      var currentPermission = await Geolocator.checkPermission();

      if (currentPermission == LocationPermission.denied) {
        currentPermission = await Geolocator.requestPermission();
      }

      if (currentPermission == LocationPermission.denied) {
        return Failure(AsyncResultException('Permissão de localização negada.'));
      }

      if (currentPermission == LocationPermission.deniedForever) {
        return Failure(AsyncResultException('Permissão de localização permanentemente negada.'));
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      return Success(UserCoordinates(
        latitude: position.latitude,
        longitude: position.longitude,
      ));
    } on DioException catch (e) {
      return Failure(AsyncResultException('Erro ao buscar locais de agendamento: $e'));
    } on Exception catch (e) {
      return Failure(AsyncResultException('Erro ao buscar locais de agendamento: $e'));
    }
  }
}
