import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../../data/models/digital_certificate_place.dart';
import '../../data/models/schedule_digital_certificate_request.dart';
import '../../data/repositories/digital_certificate_repository.dart';
import '../../services/digital_certificate_service.dart';
import '../domain/models/digital_certificate_personal_model.dart';

class PersonalViewModel extends ChangeNotifier {
  final DigitalCertificateRepository _digitalCertificateRepository;

  final DigitalCertificateService _digitalCertificateService;

  DigitalCertificatePersonalModel personalModel;

  DigitalCertificateScheduleType get scheduleType => personalModel.scheduleType;

  DigitalCertificateScheduleType selectedScheduleType;

  bool isExpressTypeAvailable = false;

  late final loadCommand = Command0(_handleLoad);

  late final loadDigitalCertificatePlacesCommand = Command0(_handleLoadDigitalCertificatePlaces);

  late final scheduleDigitalCertificateCommand = Command0(_handleScheduleDigitalCertificate);

  List<DigitalCertificatePlace> digitalCertificatePlaces = [];

  PersonalViewModel({
    required this.personalModel,
    required DigitalCertificateRepository digitalCertificateRepository,
    required DigitalCertificateService digitalCertificateService,
  })  : selectedScheduleType = personalModel.scheduleType,
        _digitalCertificateRepository = digitalCertificateRepository,
        _digitalCertificateService = digitalCertificateService;

  AsyncResult<Unit> _handleScheduleDigitalCertificate() async {
    final date = personalModel.date;
    final time = personalModel.time;

    if (date == null || time == null) {
      return Failure(Exception('Data e hora não podem ser nulas'));
    }

    try {
      final result = await _digitalCertificateService.scheduleDigitalCertificate(ScheduleDigitalCertificateRequest(
        type: scheduleType,
        date: date,
        time: time,
        placeId: personalModel.place?.id,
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
      final places = await _digitalCertificateRepository.getDigitalCertificatePlaces();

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
    personalModel = personalModel.copyWith(
      date: null,
      time: null,
      place: null,
      scheduleType: scheduleType,
    );

    notifyListeners();
  }

  void updateDate(DateTime date) {
    personalModel = personalModel.copyWith(
      date: date,
    );

    notifyListeners();
  }

  void updateTime(DateTime time) {
    personalModel = personalModel.copyWith(
      time: time,
    );

    notifyListeners();
  }

  void updatePlace(DigitalCertificatePlace place) {
    personalModel = personalModel.copyWith(
      place: place,
    );

    notifyListeners();
  }
}
