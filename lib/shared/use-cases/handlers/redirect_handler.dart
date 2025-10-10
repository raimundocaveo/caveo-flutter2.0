import '../../models/myself_model.dart';

abstract class RedirectHandler {
  RedirectHandler setNext(RedirectHandler next);
  Future<void> handle(Myself? data);
}
