import 'package:result_dart/result_dart.dart';

import '../../domain/entities/user.entity.dart';
import '../../features/auth/services/auth_storage.dart';
import '../../features/terms/repositories/terms_repository.dart';
import '../../features/user/data/repository/user_repository.dart';
import '../../features/user/services/user_storage.dart';
import '../models/myself_model.dart';
import 'handlers/change_password_redirect_handler.dart';
import 'handlers/document_form_redirect_handler.dart';
import 'handlers/enterprise_opening_redirect_handler.dart';
import 'handlers/face_recognition_redirect_handler.dart';
import 'handlers/onboarding_banking_redirect_handler.dart';
import 'handlers/redirect_handler.dart';
import 'handlers/schedule_ecpf_redirect_handler.dart';
import 'handlers/terms_redirect_handler.dart';

class RedirectPageUseCase {
  final AuthStorage _authStorage;
  final UserRepository _userRepository;
  final TermsRepository termsRepository;

  final UserStorage _userStorage;
  late final RedirectHandler _redirectHandler;

  RedirectPageUseCase(
    this._authStorage,
    this._userRepository,
    this._userStorage,
    this.termsRepository,
  ) {
    _redirectHandler = ChangePasswordRedirectHandler(_authStorage);
    _redirectHandler
        .setNext(TermsRedirectHandler())
        .setNext(DocumentFormRedirectHandler())
        .setNext(FaceRecognitionRedirectHandler())
        .setNext(ScheduleECPFRedirectHandler())
        .setNext(EnterpriseOpeningRedirectHandler())
        .setNext(OnboardingBankingRedirectHandler());
  }

  AsyncResult<Unit> execute(LoggedUser loggedUser) async {
    try {
      final result = await _userRepository.getMyself();

      if (result.isError()) {
        return Failure(result.exceptionOrNull()!);
      }

      final data = result.getOrNull();

      if (data == null) {
        return Failure(Exception('Ocorreu um problema ao buscar os dados'));
      }

      final terms = await termsRepository.getTerms();

      final termsData = terms.getOrNull();

      final hasUnsignedTerms = termsData?.terms.isNotEmpty ?? false;

      final hasAcceptedTerms =
          (data.acceptedTermsOfUse ?? false) && !hasUnsignedTerms;

      final myself = Myself(
        acceptedTermsOfUse: hasAcceptedTerms,
        avatarUrl: data.avatarUrl,
        crm: data.crm,
        email: data.email,
        balanceOfTheMonthPdf: data.balanceOfTheMonthPdf,
        cpf: data.cpf,
        enterprises: data.enterprises,
        isFromSaoPaulo: data.isFromSaoPaulo,
        name: data.name,
        pendingTaxes: data.pendingTaxes,
        phone: data.phone,
        urlPdfCadastralStatus: data.urlPdfCadastralStatus,
        userDocument: data.userDocument,
        documentsCollected: data.documentsCollected,
        hasScheduling: data.hasScheduling,
        cadastralStatus: data.cadastralStatus,
        isFaceRecognitionRequired: data.isFaceRecognitionRequired,
      );

      await _userStorage.saveMySelfData(myself);

      await _redirectHandler.handle(myself);

      return const Success(unit);
    } on Exception {
      return Failure(Exception('Ocorreu um erro inesperado'));
    }
  }
}
