import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import '../../../domain/entities/user.entity.dart';
import '../../../shared/models/myself_model.dart';
import '../../../shared/use-cases/redirect_page_usecase.dart';
import '../../auth/services/auth_storage.dart';
import '../../user/services/user_storage.dart';

class SplashViewModel {
  final AuthStorage _authStorage;
  final RedirectPageUseCase _redirectPageUseCase;
  final UserStorage _userStorage;

  SplashViewModel(
      this._authStorage, this._redirectPageUseCase, this._userStorage);

  late final isAuthenticatedUserCommand = Command0(_handleUser);

  AsyncResult<Myself> get myself async => await _userStorage.getMySelfData();

  AsyncResult<Unit> _handleUser() async {
    final storage = await _authStorage.getUser();

    if (storage.isError()) {
      return Failure(Exception('Erro ao buscar o usuário'));
    }

    final user = storage.getOrNull();

    if (user == null) return Failure(Exception('Usuário não autenticado'));

    final loggedUser = LoggedUser(
      id: user.id,
      name: user.name,
      email: user.email,
      avatar: user.avatar,
      crm: user.crm,
      token: user.token,
      resetPassword: user.resetPassword,
    );
    final savedUserResult = await _authStorage.saveUser(loggedUser);

    if (savedUserResult.isError()) {
      return Failure(Exception('Erro ao salvar o usuário'));
    }

    await _authStorage.saveToken(loggedUser.token);

    final redirectResult = await _redirectPageUseCase.execute(loggedUser);

    if (redirectResult.isError()) {
      return Failure(Exception('Erro ao redirecionar para a página'));
    }

    return const Success(unit);
  }
}
