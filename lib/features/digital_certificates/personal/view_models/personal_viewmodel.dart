import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../domain/models/digital_certificate_personal_model.dart';

class PersonalViewModel extends ChangeNotifier {
  DigitalCertificatePersonalModel digitalCertificatePersonalModel;

  DigitalCertificateScheduleType get scheduleType => digitalCertificatePersonalModel.scheduleType;

  DigitalCertificateScheduleType selectedScheduleType;

  bool isExpressTypeAvailable = false;

  late final Command0 loadCommand = Command0(_handleLoad);

  PersonalViewModel({
    required this.digitalCertificatePersonalModel,
  }) : selectedScheduleType = digitalCertificatePersonalModel.scheduleType;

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

  void updateScheduleType(DigitalCertificateScheduleType scheduleType) {
    digitalCertificatePersonalModel = digitalCertificatePersonalModel.copyWith(
      date: null,
      time: null,
      place: null,
      scheduleType: scheduleType,
    );

    notifyListeners();
  }

  void updateDate(DateTime date) {
    digitalCertificatePersonalModel = digitalCertificatePersonalModel.copyWith(
      date: date,
    );

    notifyListeners();
  }

  void updateTime(DateTime time) {
    digitalCertificatePersonalModel = digitalCertificatePersonalModel.copyWith(
      time: time,
    );

    notifyListeners();
  }

  void updatePlace(Place place) {
    digitalCertificatePersonalModel = digitalCertificatePersonalModel.copyWith(
      place: place,
    );

    notifyListeners();
  }
}
