import 'package:dio/dio.dart';
import 'package:provider/provider.dart';

import '../../../shared/services/v2/async_http_client.dart';
import '../../../shared/use-cases/redirect_page_usecase.dart';
import '../../user/services/user_storage.dart';
import '../data/repositories/auth_repository.dart';
import '../data/repositories/auth_repository_impl.dart';
import '../domain/dtos/credentials.dart';
import '../services/auth_storage.dart';
import '../view_models/change_password_viewmodel.dart';
import '../view_models/forgot_password_viewmodel.dart';
import '../view_models/login_viewmodel.dart';

final authProviders = [
  Provider<Credentials>.value(value: Credentials()),
  Provider<AuthRepository>(
    create: (context) {
      final dio = Dio();
      
      return AuthRepositoryImpl(
        dio: dio,
        authStorage: context.read<AuthStorage>(),
        painelAdminclient: AsyncHttpClient(
          type: HttpClientType.painelAdmin,
          authStorage: context.read<AuthStorage>(),
        ),
        apiClient: AsyncHttpClient(
          authStorage: context.read<AuthStorage>(),
        ),
      );
    },
  ),
  ChangeNotifierProvider<LoginViewModel>(
    create: (context) => LoginViewModel(
        context.read<AuthRepository>(),
        context.read<Credentials>(),
        context.read<RedirectPageUseCase>(),
        context.read<UserStorage>()),
  ),
  ChangeNotifierProvider<ForgotPasswordViewModel>(
      create: (context) =>
          ForgotPasswordViewModel(context.read<AuthRepository>())),
  ChangeNotifierProvider<ChangePasswordViewModel>(
      create: (context) => ChangePasswordViewModel(
          context.read<AuthRepository>(),
          context.read<RedirectPageUseCase>(),
          context.read<AuthStorage>())),
];
