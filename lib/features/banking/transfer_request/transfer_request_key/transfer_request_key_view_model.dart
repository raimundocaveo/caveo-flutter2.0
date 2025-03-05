import 'package:dio/dio.dart';

import '../../../../support/extensions/general_extensions.dart';
import '../../models/pix_key_authorization_status.dart';
import '../../models/transfer_keys.dart';
import '../../use_cases/check_authorized_pix_key_use_case.dart';
import '../../use_cases/get_pix_key_info_use_case.dart';
import '../../use_cases/get_pix_key_options_use_case.dart';
import '../../use_cases/get_pix_key_use_case.dart';
import 'transfer_request_key_view_controller.dart';

class TransferRequestKeyViewModel extends TransferRequestKeyProtocol {
  late final String? defaultPixKey;
  late final String documentNumber;
  late final num total;

  bool _isLoading = false;
  TransferKeyType? _selectedKeyType;
  bool _isButtonDisabled = true;
  String _inputValue = '';
  bool _hasPixKey = false;
  late String _pixKey;
  bool _isValidatingKey = false;

  String? _pixCPFOption;
  String? _pixEmailOption;
  String? _pixPhoneOption;

  final GetPixKeyUseCase getPixKeyUseCase;
  final GetPixKeyInfoUseCase getPixKeyInfoUseCase;
  final GetPixKeyOptionsUseCase getPixKeyOptionsUseCase;
  final GetPixKeyIsAuthorizedUseCase getPixKeyIsAuthorizedUseCase;

  TransferRequestKeyViewModel({
    required this.getPixKeyUseCase,
    required this.getPixKeyInfoUseCase,
    required this.getPixKeyOptionsUseCase,
    required this.getPixKeyIsAuthorizedUseCase,
    this.defaultPixKey = '',
    required this.documentNumber,
    required this.total,
  }) {
    _pixKey = defaultPixKey ?? '';
  }

  @override
  String get selectedKeyType => _selectedKeyType?.label ?? '';

  @override
  bool get isButtonDisabled => _isButtonDisabled;

  @override
  String get inputValue => _inputValue;

  @override
  bool get isLoading => _isLoading;

  @override
  bool get hasPixKey => _hasPixKey;

  @override
  String get pixKey => _pixKey;

  @override
  String? get pixCPFOption => _pixCPFOption;

  @override
  String? get pixEmailOption => _pixEmailOption;

  @override
  String? get pixPhoneOption => _pixPhoneOption;

  @override
  bool get isValidatingKey => _isValidatingKey;

  void setLoadingState(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void setValidatingKeyState(bool isValidatingKey) {
    _isValidatingKey = isValidatingKey;
    notifyListeners();
  }

  @override
  void updateSelectedKeyType(TransferKeyType keyType, String keyValue) {
    _selectedKeyType = TransferKeyType.values.firstWhere(
      (type) => type.label == keyType.label,
      orElse: () => throw ArgumentError('Invalid key type: ${keyType.label}'),
    );
    _isButtonDisabled = _selectedKeyType == null;
    _inputValue = '';
    notifyListeners();
  }

  @override
  Future<void> onTapNext() async {
    String pixKey;

    final keysMap = {
      'cpf': pixCPFOption,
      'email': pixEmailOption,
      'phone': pixPhoneOption,
    };

    if (_selectedKeyType != null) {
      pixKey = keysMap[_selectedKeyType!.name]!;
    } else {
      pixKey = inputValue;
    }

    notifyListeners();

    final isPixKeyValid = await validatePixKey(pixKey);

    if (!isPixKeyValid) {
      return;
    }

    final isKeyAuthorized = await registerAuthorizedKey(pixKey);

    if(!isKeyAuthorized) {
      onRegisterNewPixKey?.call(
        total: total,
        pixKey: pixKey,
        documentNumber: pixCPFOption!,
      );
      return;
    }

    didTapNext?.call(total, pixKey, pixCPFOption!);
  }

  @override
  void updateInputValue(String value) {
    _inputValue = value;
    _selectedKeyType = null;
    _isButtonDisabled = value.isEmpty;
    notifyListeners();
  }

  @override
  Future<void> loadContent() async {
    setLoadingState(true);
    await fetchPixKey();
    await fetchPixKeyOptions();
    setLoadingState(false);
  }

  Future<void> fetchPixKey() async {
    try {
      final response = await getPixKeyUseCase.execute();
      _hasPixKey = response.key.isNotNull();
      _pixKey = response.key ?? '';
      _inputValue = _pixKey;
      _isButtonDisabled = false;
      notifyListeners();
    } on DioException catch (e) {
      final statusCode = e.response?.statusCode;

      if (statusCode == 404) {
        _hasPixKey = false;
        return;
      }

      showErrorMessage?.call('Erro ao carregar chave Pix');
    } on Exception {
      showErrorMessage?.call('Erro inesperado ao carregar chave Pix');
    }
  }

  Future<void> fetchPixKeyOptions() async {
    final response = await getPixKeyOptionsUseCase.execute();
    _pixCPFOption = response.cpf;
    _pixEmailOption = response.email;
    _pixPhoneOption = response.phone;
  }

  Future<bool> validatePixKey(String key) async {
    setValidatingKeyState(true);

    try {
      final response = await getPixKeyInfoUseCase.execute(key, pixCPFOption!);
      
      if (response?.isPixKeyOwner == true) {
        return true;
      }

      showErrorMessage?.call('Chave Pix não pertence ao usuário');
      return false;
    } on DioException catch (e) {
      _handlePixInfoDioError(e, key);
    } on Exception {
      showErrorMessage?.call('Erro inesperado ao validar chave Pix');
    } finally {
      setValidatingKeyState(false);
    }

    return false;
  }

  void _handlePixInfoDioError(DioException e, String key) {
    final errorResponse = e.response?.data;
    final errorResponseMessage = errorResponse?['data'];
    final error = errorResponse?['message'];
    final translationError = errorResponseMessage?['translation'];

    if (error.toString() == 'Validation Error') {
      showErrorMessage?.call('Chave Pix inválida, sua chave precisa ser um CPF, e-mail, telefone ou chave aleatória');
      return;
    }

    if (errorResponseMessage == null) {
      showErrorMessage?.call('Erro ao validar chave Pix');
      return;
    }

    if (translationError != null && translationError == 'A chave pix $key nao esta sendo utilizada.') {
      showErrorMessage?.call('Chave Pix não encontrada');
      return;
    } 
    
    showErrorMessage?.call('Erro ao validar chave Pix');
  }

  Future<bool> registerAuthorizedKey(String pixKey) async {
    final response = await getPixKeyIsAuthorizedUseCase.execute(pixKey: pixKey);
    return response.status == PixKeyAuthorizationStatus.authorized;
  }
}
