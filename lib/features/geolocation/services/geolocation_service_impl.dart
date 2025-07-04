import 'package:dio/dio.dart';
import 'package:geolocator/geolocator.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../support/extensions/async_result_exception.dart';
import '../data/models/user_coordinates.dart';
import 'geolocation_service.dart';

class GeolocationServiceImpl implements GeolocationService {
  @override
  AsyncResult<UserCoordinates> getUserCoordinates() async {
    try {
      final permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        final newPermission = await Geolocator.requestPermission();

        if (newPermission == LocationPermission.denied) {
          return Failure(AsyncResultException('Permissão de localização negada.'));
        }
      }

      if (permission == LocationPermission.deniedForever) {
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
