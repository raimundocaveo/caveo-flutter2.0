import 'package:lucid_validation/lucid_validation.dart';

import '../../../../models/user_session.dart';

class UserSessionValidator extends LucidValidator<UserSession> {
  UserSessionValidator() {
    ruleFor((session) => session.userId, key: 'userId')
        .notEmpty(message: 'User ID is required');

    ruleFor((session) => session.name, key: 'name')
        .notEmpty(message: 'Name is required');

    ruleFor((session) => session.email, key: 'email')
        .notEmpty(message: 'Email is required')
        .matchesPattern(
          r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
          message: 'Invalid email format',
        );

    ruleFor((session) => session.token, key: 'token')
        .notEmpty(message: 'Token is required');

    ruleFor((session) => session.crm, key: 'crm')
        .notEmpty(message: 'CRM is required');

    ruleFor((session) => session.avatar, key: 'avatar')
        .notEmpty(message: 'Avatar is required');
  }
}
