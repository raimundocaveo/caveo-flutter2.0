import '../../../api/routes/profile_routes.dart';
import '../../../models/enterprise_session.dart';
import '../../../models/server_error.dart';
import '../../../models/user_session.dart';
import '../models/sign_in_request.dart';

typedef Success = void Function(UserSession userSession, EnterpriseSession enterpriseSession);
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
          final userSession = UserSession.fromMap(response['user']);
          final enterpriseSession = EnterpriseSession.fromMap(response['enterprises'].first);

          success?.call(userSession, enterpriseSession);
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
