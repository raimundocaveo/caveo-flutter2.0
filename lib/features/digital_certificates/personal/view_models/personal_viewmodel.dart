import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../../data/models/digital_certificate_place.dart';
import '../../data/repositories/digital_certificate_repository.dart';
import '../domain/models/digital_certificate_personal_model.dart';

class PersonalViewModel extends ChangeNotifier {
  final DigitalCertificateRepository _digitalCertificateRepository;

  DigitalCertificatePersonalModel personalModel;

  DigitalCertificateScheduleType get scheduleType => personalModel.scheduleType;

  DigitalCertificateScheduleType selectedScheduleType;

  bool isExpressTypeAvailable = false;

  late final Command0 loadCommand = Command0(_handleLoad);

  late final Command0 loadDigitalCertificatePlacesCommand = Command0(_handleLoadDigitalCertificatePlaces);

  List<DigitalCertificatePlace> digitalCertificatePlaces = [];

  PersonalViewModel({
    required this.personalModel,
    required DigitalCertificateRepository digitalCertificateRepository,
  })  : selectedScheduleType = personalModel.scheduleType,
        _digitalCertificateRepository = digitalCertificateRepository;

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
