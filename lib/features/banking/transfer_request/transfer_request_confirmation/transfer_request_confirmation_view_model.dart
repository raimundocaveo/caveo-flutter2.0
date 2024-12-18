import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../../../../support/extensions/double_formatter.dart';
import '../../use_cases/confirm_2fa_pix_use_case.dart';
import '../../use_cases/get_pix_key_info_use_case.dart';
import '../../use_cases/transfer_pix_use_case.dart';
import 'transfer_request_confirmation_view_controller.dart';

class TransferRequestConfirmationViewModel
    extends TransferRequestConfirmationProtocol {
  @override
  late final num inputValue;

  @override
  late final String pixKey;
  late final String documentNumber;

  String _ownerName = '';
  String _bankName = '';

  bool _isLoading = false;
  bool _isTransferingPix = false;

  final GetPixKeyInfoUseCase getPixKeyInfoUseCase;
  final TransferPixUseCase transferPixUseCase;
  final Confirm2faPixPaymentUseCase confirm2faPixPaymentUseCase;

  TransferRequestConfirmationViewModel(
      {required this.inputValue,
      required this.getPixKeyInfoUseCase,
      required this.transferPixUseCase,
      required this.pixKey,
      required this.documentNumber,
      required this.confirm2faPixPaymentUseCase});

  @override
  String get inputValueFormatted => inputValue.toDouble().toMoney();

  @override
  bool get isLoading => _isLoading;

  @override
  bool get isTransferingPix => _isTransferingPix;

  @override
  String get ownerName => _ownerName;

  @override
  String get bankName => _bankName;

  @override
  void setLoadingState(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void setTransferingPixState(bool isTransferingPix) {
    _isTransferingPix = isTransferingPix;
    notifyListeners();
  }

  @override
  Future<void> onTapNext() async {
    setTransferingPixState(true);
    await transferPix();
    setTransferingPixState(false);
  }

  @override
  Future<void> loadContent() async {
    setLoadingState(true);

    await fetchPixInfo();

    setLoadingState(false);
  }

  Future<void> fetchPixInfo() async {
    try {
      final response =
          await getPixKeyInfoUseCase.execute(pixKey, documentNumber);

      _bankName = response.financialInstitution ?? '';
      _ownerName = response.ownerName ?? '';
    } on Exception catch (e) {
      debugPrint('Error Bank Info: $e');
    }
  }

  Future<void> transferPix() async {
    try {
      const uuid = Uuid();

      final pixKeyInfo =
          await getPixKeyInfoUseCase.execute(pixKey, documentNumber);

      final response = await transferPixUseCase.execute(
        uuid.v4(),
        'key',
        pixKey,
        inputValue,
        pixKeyInfo.endToEndId ?? '',
        'Transferência PIX',
        {
          'approver_document_number': '41432357816',
          'contact_type': 'email',
        },
      );

      debugPrint('Response Transfer Pix: $response');

      if (response.pixTransferStatus == 'pending_2fa_approval') {
        onTwoFaRequested!(
            'a5c47c3c-7371-4ec7-9b64-bb5d11866cfa', response.pixTransferKey!);
      } else {
        didTapNext!();
      }
    } on DioException catch (e) {
      debugPrint('Error Transfer Pix: ${e.response}');
    }
  }

  @override
  Future<void> confirmTwoFaTaxes(
      String accountKey, String pixTransferKey, String token) async {
    await confirm2faPixPaymentUseCase.execute(
        accountKey, pixTransferKey, token);
  }
}
