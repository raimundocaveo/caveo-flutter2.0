import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_kyc_qitech/flutter_kyc_qitech.dart';
import 'package:uuid/uuid.dart';

import '../../../../api/routes/banking_routes.dart';
import '../../../../api/routes/profile_routes.dart';
import '../../../../config/config_provider.dart';
import '../../../../core/domain/entities/logger_metadata.dart';
import '../../../../shared/services/logger/logger_service.dart';
import '../../../../support/extensions/general_extensions.dart';
import '../../models/pix_key_authorization_status.dart';
import '../../models/transfer_keys.dart';
import '../../use_cases/check_authorized_pix_key_use_case.dart';
import '../../use_cases/get_pix_key_info_use_case.dart';
import '../../use_cases/get_pix_key_options_use_case.dart';
import '../../use_cases/get_pix_key_use_case.dart';
import '../../use_cases/get_user_profile_use_case.dart';
import '../../use_cases/send_face_recognition_key_authorized_accounts.dart';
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

    setValidatingKeyState(true);

    try {
      final isPixKeyValid = await validatePixKey(pixKey);

      if (!isPixKeyValid) {
        return;
      }

      final isKeyAuthorized = await registerAuthorizedKey(pixKey);

      if (!isKeyAuthorized) {
        await doFaceRecognition(pixKey);
        return;
      }

      didTapNext?.call(total, pixKey, pixCPFOption!);
    } on DioException catch (e) {
      LoggerService.error(
        'Erro ao validar chave Pix',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TransferRequestKeyViewModel',
          additionalData: {'action': 'validate_pix_key'},
          response: {
            'error_message':
                e.response?.data?['message'] ?? 'Erro ao validar chave Pix',
            'status_code': e.response?.statusCode,
            'stack_trace': e.stackTrace.toString(),
          },
        ),
      );
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao validar chave Pix',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TransferRequestKeyViewModel',
          additionalData: {'action': 'validate_pix_key'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    } finally {
      setValidatingKeyState(false);
    }
  }

  @override
  void updateInputValue(String value) {
    _inputValue = value;
    _selectedKeyType = null;
    _isButtonDisabled = value.isEmpty;
    notifyListeners();
  }

  Future<void> doFaceRecognition(String pixKey) async {
    try {
      final sessionId = const Uuid().v4();

      final user =
          await GetUserProfileUseCase(routes: ProfileRoutes()).execute();

      if (user.cpf.isNull() || user.cpf == null) {
        throw Exception('CPF is null');
      }

      final qitechKycPlugin = FlutterKycQitech();

      await qitechKycPlugin.startDeviceScan(
        ConfigProvider.instance.apiKeyDeviceScan,
        user.cpf!,
        sessionId,
        sessionId,
        'DEVICE_SCAN_AUTHORIZED_ACCOUNT_REGISTRATION',
        ConfigProvider.instance.qitechEnvironment,
      );

      final rawResponse = await qitechKycPlugin.startFaceRecon(
        ConfigProvider.instance.apiKeyFaceReconAccountAuthorization,
        sessionId,
        '#FFFFFF',
        '#0052CC',
        ConfigProvider.instance.qitechEnvironment,
        FaceReconAudioConfiguration.disable,
        true,
        true,
        true,
        true,
        user.cpf!,
      );

      if (rawResponse == null) {
        throw Exception('Face recon response is null');
      }

      final response = json.decode(rawResponse) as Map<String, dynamic>;

      final imageKey = response['image_key'] as String;

      final faceRecognitionRequest =
          await SendFaceRecognitionKeyAuthorizedAccountsUseCase(
                  routes: BankingRoutes())
              .execute(
        faceRecognitionKey: imageKey,
        sessionId: sessionId,
        targetPixKey: pixKey,
      );

      if (faceRecognitionRequest.status == 'authorized') {
        didTapNext?.call(
          total,
          pixKey,
          pixCPFOption!,
        );
        return;
      }

      onNavigateToRegisterNewPixKey?.call(
          total: total, pixKey: pixKey, documentNumber: pixCPFOption!);
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao realizar o reconhecimento facial',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TransferRequestKeyViewModel',
          additionalData: {'action': 'do_face_recognition'},
          response: {
            'error_message': e.response?.data?['message'] ??
                'Erro ao realizar o reconhecimento facial',
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao realizar o reconhecimento facial',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TransferRequestKeyViewModel',
          additionalData: {'action': 'do_face_recognition'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    }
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
    } on DioException catch (e, stackTrace) {
      final statusCode = e.response?.statusCode;

      if (statusCode == 404) {
        _hasPixKey = false;
        return;
      }

      LoggerService.error(
        'Erro ao carregar chave Pix',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TransferRequestKeyViewModel',
          additionalData: {'action': 'fetch_pix_key'},
          response: {
            'error_message':
                e.response?.data?['message'] ?? 'Erro ao carregar chave Pix',
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );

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
    try {
      final response = await getPixKeyInfoUseCase.execute(key, pixCPFOption!);

      if (response?.isPixKeyOwner == true) {
        return true;
      }

      showErrorMessage?.call('Chave Pix não pertence ao usuário');
      return false;
    } on DioException catch (e, stackTrace) {
      debugPrint('DioException: ${e.message}');
      LoggerService.error(
        'Erro ao validar chave Pix',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TransferRequestKeyViewModel',
          additionalData: {'action': 'validate_pix_key'},
          response: {
            'error_message':
                e.response?.data?['message'] ?? 'Erro ao validar chave Pix',
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      _handlePixInfoDioError(e, key);
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao validar chave Pix',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TransferRequestKeyViewModel',
          additionalData: {'action': 'validate_pix_key'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      showErrorMessage?.call('Erro inesperado ao validar chave Pix');
    }

    return false;
  }

  void _handlePixInfoDioError(DioException e, String key) {
    final errorResponse = e.response?.data;
    final errorResponseMessage = errorResponse?['data'];
    final error = errorResponse?['message'];
    final translationError = errorResponseMessage?['translation'];

    if (error.toString() == 'Validation Error') {
      showErrorMessage?.call(
          'Chave Pix inválida, sua chave precisa ser um CPF, e-mail, telefone ou chave aleatória');
      return;
    }

    if (errorResponseMessage == null) {
      showErrorMessage?.call('Erro ao validar chave Pix');
      return;
    }

    if (translationError != null &&
        translationError == 'A chave pix $key nao esta sendo utilizada.') {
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
