import 'package:flutter/foundation.dart';

import '../../../shared/models/empresa_model.dart';
import '../../../shared/models/myself_model.dart';
import '../../../shared/models/nps_survicate_model.dart';

class UserProfile extends ChangeNotifier {
  String id;
  String userId;
  String name;
  String cpf;
  String email;
  String? crm;
  String phone;
  String avatarUrl;
  int pendingTaxes;
  double cadastralStatus;
  String userDocument;
  bool acceptedTermsOfUse;
  bool documentsCollected;
  List<Empresa> enterprises;
  bool hasSubscription;
  bool hasScheduling;

  BusinessProfile businessProfile;
  bool isFromSaoPaulo;
  NpsSurvicateModel? nps; // ✅ Dados do NPS vindos do myself

  UserProfile({
    required this.id,
    required this.userId,
    required this.name,
    required this.cpf,
    required this.email,
    this.crm,
    required this.phone,
    required this.avatarUrl,
    required this.pendingTaxes,
    required this.cadastralStatus,
    required this.userDocument,
    required this.acceptedTermsOfUse,
    required this.documentsCollected,
    required this.enterprises,
    required this.hasSubscription,
    required this.hasScheduling,
    required this.businessProfile,
    required this.isFromSaoPaulo,
  });

  void fromMyself(Myself model) {
    final id = model.userId;

    if (id == null || id.isEmpty) {
      throw ArgumentError('User ID cannot be null or empty');
    }

    this.id = id;
    userId = id;
    name = model.name ?? '-';
    cpf = model.cpf ?? '-';
    email = model.email ?? '-';
    crm = model.crm;
    phone = model.phone ?? '-';
    avatarUrl = model.avatarUrl ??
        'https://caveo-production.s3.amazonaws.com/AVATARDEFAULT.png';
    pendingTaxes = model.pendingTaxes ?? 0;
    cadastralStatus = model.cadastralStatus ?? 0.0;
    userDocument = model.userDocument ?? '-';
    acceptedTermsOfUse = model.acceptedTermsOfUse ?? false;
    documentsCollected = model.documentsCollected ?? true;
    enterprises = model.enterprises ?? [];
    hasSubscription = model.hasSubscription ?? false;
    hasScheduling = model.hasScheduling ?? false;
    businessProfile = model.businessProfile ?? BusinessProfile.companyOpening;
    isFromSaoPaulo = model.isFromSaoPaulo ?? false;
    nps = model.nps; // ✅ Copia os dados do NPS

    notifyListeners();
  }
}
