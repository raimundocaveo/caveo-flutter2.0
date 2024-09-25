import '../../../api/routes/payment_routes.dart';
import '../../../models/server_error.dart';
import '../models/overdue_tributes.dart';

typedef Success = void Function(List<OverdueTributes> overdueTributes);
typedef Failure = void Function(ServerError error);

abstract class GetOverdueStatementsUseCaseProtocol {
  void execute({Success? success, Failure? failure});
}

class GetOverdueStatementsUseCase extends GetOverdueStatementsUseCaseProtocol {
  final PaymentRoutesProtocol routes;

  GetOverdueStatementsUseCase({required this.routes});

@override
void execute({Success? success, Failure? failure}) {
  routes.getOverdueStatements(
    success: (result) {
      try {        
        final overdueTributes = (result['message'] as List)
        .map((json) => OverdueTributes.fromMap(json))
        .toList();

        success?.call(overdueTributes);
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
