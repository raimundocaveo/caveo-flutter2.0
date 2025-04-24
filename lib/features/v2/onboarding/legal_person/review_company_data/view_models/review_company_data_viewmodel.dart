import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

class ReviewCompanyDataViewModel extends ChangeNotifier {
  late final loadCommand = Command0(_loadCommand);

  AsyncResult<Unit> _loadCommand() async {
    await Future.delayed(const Duration(seconds: 2));
    return const Success(unit);
  }
}
