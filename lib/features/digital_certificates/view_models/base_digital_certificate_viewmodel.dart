import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import '../data/models/digital_certificate_model.dart';
import '../data/models/digital_certificate_place.dart';
import '../data/models/schedule_digital_certificate_request.dart';
import '../data/repositories/digital_certificate_repository.dart';
import '../services/digital_certificate_service.dart';

abstract class BaseDigitalCertificateViewModel extends ChangeNotifier {
  final DigitalCertificateRepository _digitalCertificateRepository;
  final DigitalCertificateService _digitalCertificateService;
  final DigitalCertificateType _digitalCertificateType;

  DigitalCertificateModel digitalCertificateModel;

  DigitalCertificateScheduleType get scheduleType =>
      digitalCertificateModel.scheduleType;
  DigitalCertificateScheduleType selectedScheduleType;
  bool isExpressTypeAvailable = false;

  late final loadCommand = Command0(_handleLoad);
  late final loadDigitalCertificatePlacesCommand =
      Command0(_handleLoadDigitalCertificatePlaces);
  late final scheduleDigitalCertificateCommand =
      Command0(_handleScheduleDigitalCertificate);

  List<DigitalCertificatePlace> digitalCertificatePlaces = [];

  BaseDigitalCertificateViewModel({
    required this.digitalCertificateModel,
    required DigitalCertificateRepository digitalCertificateRepository,
    required DigitalCertificateService digitalCertificateService,
    required DigitalCertificateType digitalCertificateType,
  })  : selectedScheduleType = digitalCertificateModel.scheduleType,
        _digitalCertificateRepository = digitalCertificateRepository,
        _digitalCertificateService = digitalCertificateService,
        _digitalCertificateType = digitalCertificateType;
  AsyncResult<Unit> _handleScheduleDigitalCertificate() async {
    final date = digitalCertificateModel.date;
    final time = digitalCertificateModel.time;

    if (date == null || time == null) {
      return Failure(Exception('Data e hora não podem ser nulas'));
    }

    try {
      final result = await _digitalCertificateService
          .scheduleDigitalCertificate(ScheduleDigitalCertificateRequest(
        type: scheduleType,
        digitalCertificateType: _digitalCertificateType,
        date: date,
        time: time,
        placeId: digitalCertificateModel.place?.id,
      ));

      if (result.isError()) {
        return Failure(Exception(result));
      }

      return const Success(unit);
    } on DioException catch (e) {
      return Failure(e);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  AsyncResult<Unit> _handleLoad() async {
    try {
      await _handleGetExpressRouteAvailability();
      return const Success(unit);
    } on DioException catch (e) {
      return Failure(e);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  AsyncResult<Unit> _handleGetExpressRouteAvailability() async {
    try {
      final isExpressTypeAvailable = Random().nextBool();
      this.isExpressTypeAvailable = isExpressTypeAvailable;
      notifyListeners();
      return const Success(unit);
    } on DioException catch (e) {
      return Failure(e);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  AsyncResult<Unit> _handleLoadDigitalCertificatePlaces() async {
    try {
      final places =
          await _digitalCertificateRepository.getDigitalCertificatePlaces();

      if (places.isError()) {
        return Failure(Exception(places));
      }

      digitalCertificatePlaces = places.getOrNull() ?? [];
      notifyListeners();
      return const Success(unit);
    } on DioException catch (e) {
      return Failure(Exception(e));
    } on Exception catch (e) {
      return Failure(Exception(e));
    }
  }

  void updateScheduleType(DigitalCertificateScheduleType scheduleType) {
    digitalCertificateModel = digitalCertificateModel.copyWith(
      date: null,
      time: null,
      place: null,
      scheduleType: scheduleType,
    );
    notifyListeners();
  }

  void updateDate(DateTime date) {
    digitalCertificateModel = digitalCertificateModel.copyWith(date: date);
    notifyListeners();
  }

  void updateTime(DateTime time) {
    digitalCertificateModel = digitalCertificateModel.copyWith(time: time);
    notifyListeners();
  }

  void updatePlace(DigitalCertificatePlace place) {
    digitalCertificateModel = digitalCertificateModel.copyWith(place: place);
    notifyListeners();
  }
}
