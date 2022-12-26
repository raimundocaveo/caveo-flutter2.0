import '../../../api/routes/taxes_routes.dart';
import '../../../models/server_error.dart';
import '../models/month_closure.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(MonthClosure monthClosure);

abstract class GetMonthClosureUseCaseProtocol {
  void execute({required String id, Success success, Failure failure});
}

class GetMonthClosureUseCase extends GetMonthClosureUseCaseProtocol {
  final TaxesRoutesProtocol routes;

  GetMonthClosureUseCase({required this.routes});

  @override
  void execute({required String id, Success? success, Failure? failure}) {
    routes.getMonthClosure(
      id: id,
      success: (result) {
        try {
          final monthClosure = MonthClosure.fromMap(result);

          success?.call(monthClosure);
        } on Error catch (error) {
          failure?.call(error.asInternalError());
        }
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }
}
