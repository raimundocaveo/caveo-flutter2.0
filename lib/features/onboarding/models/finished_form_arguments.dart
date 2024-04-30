import '../../../shared/models/myself_model.dart';

class FinishedFormArguments {
  final String message;
  final Myself profile;

  FinishedFormArguments({
    required this.profile,
    required this.message,
  });
}
