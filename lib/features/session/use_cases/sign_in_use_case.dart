import '../../../api/routes/profile_routes.dart';
import '../../../models/server_error.dart';
import '../models/sign_in_request.dart';

typedef Success = void Function(String token, bool hasResetPassword);
typedef Failure = void Function(ServerError error, bool hasSubscription);

abstract class SignInUseCaseProtocol {
  void execute({required SignInRequest request, Success? success, Failure? failure});
}

class SignInUseCase extends SignInUseCaseProtocol {
  final ProfileRoutesProtocol routes;

  SignInUseCase({required this.routes});

  @override
  void execute({required SignInRequest request, Success? success, Failure? failure}) {
    routes.signIn(
      request: request,
      success: (response) {
        final token = response['token'];
        final hasResetPassword = response['resetPassword'];

        success?.call(token, hasResetPassword);
      },
      failure: (dioError) {
        final hasSubscription = dioError.response?.data['isSubscriptionActive'] ?? true;

        failure?.call(dioError.asServerError(), hasSubscription);
      },
    );
  }
}
