import '../../../shared/models/myself_model.dart';
import '../../../support/utils/constants.dart';
import '../use_cases/get_current_form_use_case.dart';
import '../use_cases/get_new_form_use_case.dart';
import 'document_send_view_controller.dart';

class DocumentSendViewModel extends DocumentSendProtocol {
  bool _showButton = false;
  bool _isLoadingNewForm = false;
  bool _isLoadingCurrentForm = false;

  final Myself profile;
  final GetNewFormUseCaseProtocol getNewFormUseCase;
  final GetCurrentFormUseCaseProtocol getCurrentFormUseCase;

  DocumentSendViewModel({
    required this.profile,
    required this.getNewFormUseCase,
    required this.getCurrentFormUseCase,
  });

  @override
  bool get showButton => _showButton;

  @override
  String get username => profile.name?.split(' ').first ?? '';

  @override
  bool get isLoadingCurrentForm => _isLoadingCurrentForm;

  @override
  bool get isLoadingNewForm => _isLoadingNewForm;

  @override
  void didTapCurrentForm() {
    _changeLoadingCurrentForm(true);
    getCurrentFormUseCase.execute(
      success: (form) {
        onTapForm?.call(form, profile);
        _changeLoadingCurrentForm(false);
      },
      failure: (error) {
        _changeLoadingCurrentForm(false);
      },
    );
  }

  @override
  void didTapNewForm() {
    _changeLoadingNewForm(true);
    getNewFormUseCase.execute(
      success: (form) {
        onTapForm?.call(form, profile);
        _changeLoadingNewForm(false);
      },
      failure: (error) {
        _changeLoadingNewForm(false);
      },
    );
  }

  @override
  void getForm() {
    getCurrentFormUseCase.execute(
      success: (documentForm) {
        if (documentForm.form.isNotEmpty) {
          _showButton = true;

          if (documentForm.currentQuestion == Constants.endFormPosition) {
            _showButton = false;
          }

          notifyListeners();
        }
      },
      failure: (error) {
        //TODO Impletar caso de falha do getForm()
      },
    );
  }

  /// Private function
  void _changeLoadingNewForm(bool isLoading) {
    _isLoadingNewForm = isLoading;
    notifyListeners();
  }

  void _changeLoadingCurrentForm(bool isLoading) {
    _isLoadingCurrentForm = isLoading;
    notifyListeners();
  }

  @override
  String get labelButton {
    if (profile.businessProfile == BusinessProfile.companyOpening) {
      return 'Inicar abertura de empresa';
    }

    return 'Trocar de contabilidade';
  }

  @override
  String get message {
    if (profile.businessProfile == BusinessProfile.companyOpening) {
      return 'Verificamos que você deseja abrir sua empresa e para iniciar esse processo precisamos de algumas informações.';
    }

    return 'Verificamos que você deseja trocar de contabilidade e para facilitar esse processo precisamos de algumas informações.';
  }
}
