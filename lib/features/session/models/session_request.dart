import '../../../models/enterprise_session.dart';
import '../../../models/user_session.dart';

class SessionRequest {
  final UserSession user;
  final EnterpriseSession? enterprise;

  SessionRequest.fromMap(Map<String, dynamic> map)
      : user = UserSession.fromMap(map['user']),
        enterprise = _checkCompany(map['enterprises']);

  static EnterpriseSession? _checkCompany(dynamic map) {
    if (map.isNotEmpty) {
      final enterpriseSession = EnterpriseSession.fromMap(map.first);

      return enterpriseSession;
    }
  }
}
