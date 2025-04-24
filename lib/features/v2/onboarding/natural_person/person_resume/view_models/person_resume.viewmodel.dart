import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

class PersonResumeViewModel extends ChangeNotifier {
  late final resumeCommand = Command0(_resume);

  AsyncResult<Unit> _resume() async {
    await Future.delayed(const Duration(seconds: 2));
    return const Success(unit);
  }
}
