import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../domain/models/digital_certificate_personal_model.dart';

class DigitalCertificatePersonalOptionsViewModel extends ChangeNotifier {
  final DigitalCertificatePersonalModel digitalCertificatePersonalModel;

  DigitalCertificateScheduleType selectedScheduleType;

  DigitalCertificatePersonalOptionsViewModel({
    required this.digitalCertificatePersonalModel,
  }) : selectedScheduleType = digitalCertificatePersonalModel.scheduleType;

  late final selectScheduleTypeCommand = Command1(_handleSelectScheduleType);

  AsyncResult<Unit> _handleSelectScheduleType(
    DigitalCertificateScheduleType scheduleType,
  ) async {
    try {
      digitalCertificatePersonalModel.scheduleType = scheduleType;
      notifyListeners();
      return const Success(unit);
    } on DioException catch (e) {
      return Failure(e);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  Future<void> handleUpdateScheduleType() async {
    await selectScheduleTypeCommand.execute(selectedScheduleType);
    debugPrint('Schedule type updated to $selectedScheduleType');
    notifyListeners();
  }
}
