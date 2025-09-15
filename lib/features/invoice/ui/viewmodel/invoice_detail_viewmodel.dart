import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/domain/entities/user_profile.dart';
import '../../../../design-system/tokens.dart';
import '../../../business_payers/domain/business_payer_entity.dart';
import '../../data/repository/cancel_invoice_repository.dart';
import '../../data/repository/get_invoice_repository.dart';
import '../../data/repository/send_invoice_communication_repository.dart';
import '../../domain/entities/invoice.dart';
import '../../domain/entities/payer.dart';
import '../../domain/entities/service_city.dart';
import '../../domain/value-object/invoice_amout.dart';
import '../../domain/value-object/invoice_description.dart';
import '../../domain/value-object/invoice_issue_date.dart';
import '../../domain/value-object/invoice_status.dart';
import '../model/invoice_detail.dart';

class InvoiceDetailViewModel extends ChangeNotifier {
  final GetInvoiceRepository _getInvoiceRepository;
  final CancelInvoiceRepository _cancelInvoiceRepository;
  final SendInvoiceCommunicationRepository _sendInvoiceCommunicationRepository;
  final UserProfile _userProfile;

  late final getInvoiceCommand = Command1(_getInvoice);
  late final downloadFileCommand = Command1(_downloadFile);
  late final cancelInvoiceCommand = Command1(_cancelInvoice);
  late final resendInvoiceCommand = Command0(_resendInvoice);

  InvoiceDetailViewModel({
    required GetInvoiceRepository getInvoiceRepository,
    required CancelInvoiceRepository cancelInvoiceRepository,
    required UserProfile userProfile,
    required SendInvoiceCommunicationRepository
        sendInvoiceCommunicationRepository,
  })  : _getInvoiceRepository = getInvoiceRepository,
        _cancelInvoiceRepository = cancelInvoiceRepository,
        _sendInvoiceCommunicationRepository =
            sendInvoiceCommunicationRepository,
        _userProfile = userProfile;

  InvoiceDetail? _invoice;

  InvoiceDetail? get invoice => _invoice;

  int _attempts = 0;

  int get sendAttempts => _attempts;

  void increaseSendAttempts() {
    _attempts++;
    notifyListeners();
  }

  AsyncResult<Unit> _downloadFile(String? url) async {
    if (url == null || url.isEmpty) {
      return Failure(Exception('URL inválida'));
    }

    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
      return const Success(unit);
    } else {
      return Failure(Exception('Não foi possível abrir o link'));
    }
  }

  bool canDownloadFile() {
    if (invoice == null) {
      return false;
    }

    return true;
  }

  bool get isSendAttemptingLimitExceeded {
    if (invoice == null) {
      return false;
    }

    return _attempts >= 3;
  }

  Map<String, Color> _statusTitleColor() {
    return {
      InvoiceStatusValueObject.toEmit().status: Tokens.colors.neutralDark.s500,
    };
  }

  Color getStatusTitleColor(InvoiceStatusValueObject? status) {
    return _statusTitleColor()[status?.status] ?? Colors.white;
  }

  Map<String, Color> _statusBgColor() {
    return {
      InvoiceStatusValueObject.toEmit().status: Colors.white,
      InvoiceStatusValueObject.emitting().status: Tokens.colors.brand.s700,
      InvoiceStatusValueObject.canceled().status: Tokens.colors.error.s500,
      InvoiceStatusValueObject.canceled().status: Tokens.colors.error.s500,
      InvoiceStatusValueObject.cancelFailed().status: Tokens.colors.error.s500,
      InvoiceStatusValueObject.emitted().status: Tokens.colors.brandGreen.s700,
    };
  }

  Color getStatusBgColor(InvoiceStatusValueObject? status) {
    return _statusBgColor()[status?.status] ?? Tokens.colors.brand.s700;
  }

  String getCancelButtonLabel() {
    if (InvoiceStatusValueObject.toEmit().status == invoice?.status.status) {
      return 'Cancelar solicitação';
    }

    return 'Cancelar nota fiscal';
  }

  AsyncResult<Unit> _getInvoice(String invoiceId) async {
    final result = await _getInvoiceRepository.getInvoiceById(invoiceId);
    if (result.isError()) {
      return Failure(
        result.exceptionOrNull() ?? Exception('Erro ao buscar nota fiscal'),
      );
    }

    final response = result.getOrNull();

    if (response == null) {
      return Failure(Exception('Nota fiscal não encontrada'));
    }

    _invoice = response;
    _attempts = _invoice?.sendCommunicationAttempt ?? 0;

    return const Success(unit);
  }

  bool get canEditInvoice {
    if (_invoice == null) {
      return false;
    }

    final status = _invoice?.status;
    return status == InvoiceStatusValueObject.toEmit();
  }

  bool get canDuplicateInvoice {
    if (_invoice == null) {
      return false;
    }

    final status = _invoice?.status;
    return status == InvoiceStatusValueObject.emitted();
  }

  bool get canDownloadPDF {
    if (_invoice == null) {
      return false;
    }

    return _invoice?.pdfFileUrl != null;
  }

  bool get canDownloadXML {
    if (_invoice == null) {
      return false;
    }

    return _invoice?.xmlFileUrl != null;
  }

  bool get canDownloadRANFS {
    if (_invoice == null) {
      return false;
    }

    return _invoice?.ranfsFileUrl != null;
  }

  bool get canResendInvoice {
    if (_invoice == null) {
      return false;
    }

    return canDownloadPDF || canDownloadXML;
  }

  bool get canCancelInvoice {
    if (_invoice == null) {
      return false;
    }

    final status = _invoice?.status;
    return status == InvoiceStatusValueObject.toEmit() ||
        status == InvoiceStatusValueObject.emitted();
  }

  AsyncResult<Unit> _cancelInvoice(int invoiceId) async {
    return await _cancelInvoiceRepository.cancelInvoice(invoiceId);
  }

  InvoiceEntity duplicateInvoiceEntity() {
    final invoice = _invoice;
    if (invoice == null) {
      throw ArgumentError('Invoice is null');
    }
    final duplicatedInvoice = InvoiceEntity.empty(
      _userProfile,
    );

    return duplicatedInvoice.copyWith(
      id: invoice.id,
      payer: PayerEntity.createBusinessPayer(
        businessPayer: BusinessPayerEntity.create(
          id: invoice.serviceRecipient.id,
          name: invoice.serviceRecipient.name,
          documentNumber: invoice.serviceRecipient.documentNumber.document,
          email: invoice.serviceRecipient.email,
        ),
      ),
      amount: InvoiceAmountValueObject.create(
        invoice.amount,
      ),
      description: InvoiceDescriptionValueObject.create(
        invoice.description,
      ),
      serviceCity: InvoiceServiceCityEntity(
        uf: invoice.cityDetail.uf,
        city: invoice.cityDetail.city,
      ),
      expectedDate: InvoiceExpectedDateValueObject.create(
        DateTime.now(),
      ),
    );
  }

  InvoiceEntity editInvoiceEntity() {
    final invoice = _invoice;
    if (invoice == null) {
      throw ArgumentError('Invoice is null');
    }

    final editedInvoice = InvoiceEntity.empty(
      _userProfile,
    );

    return editedInvoice.copyWith(
      id: invoice.id,
      payer: PayerEntity.createBusinessPayer(
        businessPayer: BusinessPayerEntity.create(
          id: invoice.serviceRecipient.id,
          name: invoice.serviceRecipient.name,
          documentNumber: invoice.serviceRecipient.documentNumber.document,
          email: invoice.serviceRecipient.email,
        ),
      ),
      amount: InvoiceAmountValueObject.empty()..value = invoice.amount,
      serviceCity: InvoiceServiceCityEntity(
        uf: invoice.cityDetail.uf,
        city: invoice.cityDetail.city,
      ),
      description: InvoiceDescriptionValueObject.empty()
        ..description = invoice.description,
      expectedDate: InvoiceExpectedDateValueObject.empty()
        ..value = invoice.expectedDate ?? DateTime.now(),
    );
  }

  AsyncResult<Unit> _resendInvoice() async {
    if (_invoice == null) {
      return Failure(Exception('No invoice to resend'));
    }

    final invoiceId = int.tryParse(_invoice!.id.toString());

    if (invoiceId == null) {
      return Failure(Exception('Invalid invoice ID'));
    }

    increaseSendAttempts();

    final response = await _sendInvoiceCommunicationRepository.send(
      invoiceId,
    );

    if (response.isError()) {
      return Failure(response.exceptionOrNull() ??
          Exception('Erro ao reenviar nota fiscal'));
    }

    return const Success(unit);
  }
}
