import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../domain/models/digital_certificate_personal_model.dart';

class DigitalCertificatePersonalViewModel extends ChangeNotifier {
  final DigitalCertificatePersonalModel digitalCertificatePersonalModel;

  DigitalCertificateScheduleType get scheduleType => digitalCertificatePersonalModel.scheduleType;

  late final Command0 loadCommand = Command0(_handleLoad);

  DigitalCertificatePersonalViewModel({
    required this.digitalCertificatePersonalModel,
  });

  AsyncResult<Unit> _handleLoad() async {
    try {
      return const Success(unit);
    } on DioException catch (e) {
      return Failure(e);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  void refresh() {
    notifyListeners();
  }

  void updateScheduleType(DigitalCertificateScheduleType scheduleType) {
    digitalCertificatePersonalModel.scheduleType = scheduleType;
    notifyListeners();
  }
}
