import '../../../api/routes/profile_routes.dart';
import '../../../models/server_error.dart';
import '../models/session_request.dart';
import '../models/sign_in_request.dart';

typedef Success = void Function(SessionRequest session);
typedef Failure = void Function(ServerError error, bool hasSubscription);

abstract class SignInUseCaseProtocol {
  void execute({required SignInRequest signInRequest, Success? success, Failure? failure});
}

class SignInUseCase extends SignInUseCaseProtocol {
  final ProfileRoutesProtocol routes;

  SignInUseCase({required this.routes});

  @override
  void execute({required SignInRequest signInRequest, Success? success, Failure? failure}) {
    routes.signIn(
      signInRequest: signInRequest,
      success: (response) {
        try {
          final session = SessionRequest.fromMap(response);

          success?.call(session);
        } on Error catch (error) {
          failure?.call(error.asInternalError(), false);
        }
      },
      failure: (dioError) {
        final hasSubscription = dioError.response?.data['isSubscriptionActive'] ?? false;

        failure?.call(dioError.asServerError(), hasSubscription);
      },
    );
  }
}
