import 'package:dio/dio.dart';

import '../../../../support/extensions/general_extensions.dart';
import '../../models/transfer_keys.dart';
import '../../use_cases/get_pix_key_info_use_case.dart';
import '../../use_cases/get_pix_key_options_use_case.dart';
import '../../use_cases/get_pix_key_use_case.dart';
import 'transfer_request_key_view_controller.dart';

class TransferRequestKeyViewModel extends TransferRequestKeyProtocol {
  bool _isLoading = false;
  TransferKeyType? _selectedKeyType;
  bool _isButtonDisabled = true;
  String _inputValue = '';
  bool _hasPixKey = false;
  String _pixKey = '';
  bool _isValidatingKey = false;

  String? _pixCPFOption;
  String? _pixEmailOption;
  String? _pixPhoneOption;

  final GetPixKeyUseCase getPixKeyUseCase;
  final GetPixKeyInfoUseCase getPixKeyInfoUseCase;
  final GetPixKeyOptionsUseCase getPixKeyOptionsUseCase;

  TransferRequestKeyViewModel({
    required this.getPixKeyUseCase,
    required this.getPixKeyInfoUseCase,
    required this.getPixKeyOptionsUseCase,
  });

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

    setValidatingKeyState(true);
    await fetchPixKeyInfo(pixKey);
    setValidatingKeyState(false);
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

      if(response.isNull() || response.key.isNull()) {
        throw Exception('Pix Key is null');
      }
      
      _hasPixKey = true;
      _pixKey = response.key!;
      _inputValue = _pixKey;
      _isButtonDisabled = false;
      notifyListeners();
    } on DioException catch (e) {
      final errorResponse = e.response?.data;

      final statusCode = e.response?.statusCode;

      if (statusCode == 404) {
        _hasPixKey = false;
        return;
      }

      if (errorResponse == null) {
        showErrorMessage?.call('Erro ao carregar chave Pix');
        return;
      }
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

  Future<void> fetchPixKeyInfo(String key) async {
    try {
      final response = await getPixKeyInfoUseCase.execute(key, pixCPFOption!);
      
      if (response.isPixKeyOwner.isNotNull() && response.isPixKeyOwner!) {
        didTapNext?.call(key, pixCPFOption!);
        return;
      }

      showErrorMessage?.call('Chave Pix não pertence ao usuário');
    } on DioException catch (e) {
      _handlePixInfoDioError(e, key);
    } on Exception {
      showErrorMessage?.call('Erro inesperado ao validar chave Pix');
    }
  }

  void _handlePixInfoDioError(DioException e, String key) {
    final errorResponse = e.response?.data;
    final errorResponseMessage = errorResponse?['data'];
    final error = errorResponse?['message'];
    final translationError = errorResponseMessage?['translation'];

      // if error contains  == 'Validation Error'
    if (error.toString() == 'Validation Error') {
      showErrorMessage?.call('Chave Pix inválida, sua chave precisa ser um CPF, e-mail ou telefone');
      return;
    }

    if (errorResponseMessage == null) {
      showErrorMessage?.call('Erro ao validar chave Pix');
      return;
    }

    if (translationError != null) {
      if (translationError == 'A chave pix $key nao esta sendo utilizada.') {
        showErrorMessage?.call('Chave Pix não encontrada');
        return;
      } else {
        showErrorMessage?.call('Erro ao validar chave Pix');
        return;
      }
    }
  }
}
