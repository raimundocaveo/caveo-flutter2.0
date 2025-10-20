import 'package:datadog_flutter_plugin/datadog_flutter_plugin.dart';

import '../../../models/user_session.dart';
import '../logger/logger.dart';

class RumUserService {
  static RumUserService? _instance;
  static RumUserService get instance => _instance ??= RumUserService._();

  RumUserService._();

  void identifyUser(UserSession user) {
    try {
      DatadogSdk.instance.setUserInfo(
        id: user.userId ?? user.id ?? 'unknown',
        name: user.name,
        email: user.email,
        extraInfo: {
          'user_crm': user.crm ?? '',
          'user_avatar': user.avatar ?? '',
          'user_reset_password': user.resetPassword,
          'user_has_refresh_token': user.refreshToken != null,
        },
      );

      LoggerService.info(
        'Usuário identificado no RUM',
        metadata: LoggerMetadata(
          resource: 'RumUserService',
          userId: user.userId ?? user.id,
          additionalData: {
            'action': 'identify_user',
            'user_name': user.name,
            'user_email': user.email,
          },
        ),
      );
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao identificar usuário no RUM',
        error: e,
        metadata: LoggerMetadata(
          resource: 'RumUserService',
          additionalData: {'action': 'identify_user'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    }
  }

  void updateUserAttributes(UserSession user) {
    try {
      DatadogSdk.instance.setUserInfo(
        id: user.userId ?? user.id ?? 'unknown',
        name: user.name,
        email: user.email,
        extraInfo: {
          'user_crm': user.crm ?? '',
          'user_avatar': user.avatar ?? '',
          'user_reset_password': user.resetPassword,
          'user_has_refresh_token': user.refreshToken != null,
        },
      );

      LoggerService.debug(
        'Atributos do usuário atualizados no RUM',
        metadata: LoggerMetadata(
          resource: 'RumUserService',
          userId: user.userId ?? user.id,
          additionalData: {'action': 'update_user_attributes'},
        ),
      );
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao atualizar atributos do usuário no RUM',
        error: e,
        metadata: LoggerMetadata(
          resource: 'RumUserService',
          additionalData: {'action': 'update_user_attributes'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    }
  }

  void clearUser() {
    try {
      DatadogSdk.instance.setUserInfo(
        id: '',
        name: '',
        email: '',
        extraInfo: {},
      );

      LoggerService.info(
        'Identificação do usuário removida do RUM',
        metadata: const LoggerMetadata(
          resource: 'RumUserService',
          additionalData: {'action': 'clear_user'},
        ),
      );
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao limpar identificação do usuário no RUM',
        error: e,
        metadata: LoggerMetadata(
          resource: 'RumUserService',
          additionalData: {'action': 'clear_user'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    }
  }

  void addCustomAttribute(String key, dynamic value) {
    try {
      DatadogSdk.instance.rum?.addAttribute(key, value);

      LoggerService.debug(
        'Atributo customizado adicionado ao RUM',
        metadata: LoggerMetadata(
          resource: 'RumUserService',
          additionalData: {
            'action': 'add_custom_attribute',
            'key': key,
            'value': value.toString(),
          },
        ),
      );
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao adicionar atributo customizado ao RUM',
        error: e,
        metadata: LoggerMetadata(
          resource: 'RumUserService',
          additionalData: {
            'action': 'add_custom_attribute',
            'key': key,
          },
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    }
  }

  void removeCustomAttribute(String key) {
    try {
      DatadogSdk.instance.rum?.removeAttribute(key);

      LoggerService.debug(
        'Atributo customizado removido do RUM',
        metadata: LoggerMetadata(
          resource: 'RumUserService',
          additionalData: {
            'action': 'remove_custom_attribute',
            'key': key,
          },
        ),
      );
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao remover atributo customizado do RUM',
        error: e,
        metadata: LoggerMetadata(
          resource: 'RumUserService',
          additionalData: {
            'action': 'remove_custom_attribute',
            'key': key,
          },
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    }
  }
}
