import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import '../../../../core/domain/entities/user_profile.dart';
import '../../../../design-system/tokens.dart';
import '../../../../support/extensions/date_time_formatter.dart';
import '../../data/repository/create_invoice_repository.dart';
import '../../data/repository/get_allowed_cities_repository.dart';
import '../../data/repository/get_invoice_list_repository.dart';
import '../../data/repository/get_most_recent_issue_invoice_repository.dart';
import '../../domain/value-object/invoice_status.dart';
import '../model/invoice_list_item.dart';

enum CertificateStatus {
  valid,
  expiringSoon,
  expired,
  notFound,
  invalidDeadline
}

class InvoiceViewModel extends ChangeNotifier {
  final GetMostRecentIssueInvoiceRepository _mostRecentIssueInvoiceRepository;
  final GetInvoiceListRepository _getInvoiceListUseCase;
  final GetAllowedCitiesRepository _getAllowedCitiesRepository;
  late final getMostRecentCommand = Command0(_getMostRecentInvoices);
  late final getAllowedCitiesCommand = Command0(_getAllowedCities);

  DateTime _selectedDate = DateTime.now();

  DateTime get selectedDate => _selectedDate;

  set selectedDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }

  String formatedSelectedDate() {
    final month = selectedDate.monthName();
    final formattedMonth =
        month[0].toUpperCase() + month.substring(1).toLowerCase();

    return '$formattedMonth/${selectedDate.year}';
  }

  bool _canChangeServiceCity = false;

  bool get canChangeServiceCity => _canChangeServiceCity;

  List<GetAllowedCitiesListOutput> _allowedCities = [];

  List<GetAllowedCitiesListOutput> get allowedCities => _allowedCities;

  late final UserProfile _userProfile;
  InvoiceListItem? _mostRecentInvoice;

  InvoiceListItem? get mostRecentInvoice => _mostRecentInvoice;

  final PagingController<int, InvoiceListItem> pagingController =
      PagingController(firstPageKey: 1);

  InvoiceViewModel({
    required GetMostRecentIssueInvoiceRepository mostRecentIssueInvoiceUseCase,
    required GetInvoiceListRepository getInvoiceListUseCase,
    required CreateInvoiceRepository createInvoiceRepository,
    required UserProfile userProfile,
    required GetAllowedCitiesRepository getAllowedCitiesRepository,
  })  : _getInvoiceListUseCase = getInvoiceListUseCase,
        _mostRecentIssueInvoiceRepository = mostRecentIssueInvoiceUseCase,
        _getAllowedCitiesRepository = getAllowedCitiesRepository,
        _userProfile = userProfile {
    pagingController.addPageRequestListener(
      (pageKey) async {
        await _getInvoiceList(
          pageKey,
          selectedDate,
        );
      },
    );
  }

  @override
  void dispose() {
    pagingController.dispose();
    super.dispose();
  }

  String? handleExpectedDate(InvoiceListItem invoice) {
    final isEmitted = invoice.status == InvoiceStatusValueObject.emitted();
    final isCanceled = invoice.status == InvoiceStatusValueObject.canceled();
    if (isEmitted || isCanceled) {
      return invoice.expectedDate;
    }

    return null;
  }

  Map<String, Color> _titleColor() {
    return {
      InvoiceStatusValueObject.toEmit().status: Tokens.colors.brand.s700,
      InvoiceStatusValueObject.canceled().status: Tokens.colors.error.s800,
      InvoiceStatusValueObject.cancelFailed().status: Tokens.colors.error.s800,
      InvoiceStatusValueObject.emitted().status: Tokens.colors.brandGreen.s600,
    };
  }

  Map<String, Color> _iconColor() {
    return {
      InvoiceStatusValueObject.toEmit().status: Tokens.colors.brand.s700,
      InvoiceStatusValueObject.canceled().status: Tokens.colors.error.s800,
      InvoiceStatusValueObject.cancelFailed().status: Tokens.colors.error.s800,
      InvoiceStatusValueObject.emitted().status: Tokens.colors.brandGreen.s700,
    };
  }

  Map<String, Color> _backgroundColor() {
    return {
      InvoiceStatusValueObject.toEmit().status: Tokens.colors.brand.s50,
      InvoiceStatusValueObject.canceled().status: Tokens.colors.error.s50,
      InvoiceStatusValueObject.cancelFailed().status: Tokens.colors.error.s50,
      InvoiceStatusValueObject.emitted().status: Tokens.colors.brandGreen.s50,
    };
  }

  Color getTitleColor(InvoiceStatusValueObject status) {
    return _titleColor()[status.status] ?? Tokens.colors.brand.s700;
  }

  Color getIconColor(InvoiceStatusValueObject status) {
    return _iconColor()[status.status] ?? Tokens.colors.brand.s700;
  }

  Color getBackgroundColor(InvoiceStatusValueObject status) {
    return _backgroundColor()[status.status] ?? Tokens.colors.brand.s50;
  }

  CertificateStatus getInvoiceStatus() {
    final deadline = _userProfile.enterprises.first.digitalCertificateDeadline;

    if (deadline == null) {
      return CertificateStatus.expired;
    }

    final currentDate = DateTime.now();

    final deadLineParsed = DateTime.tryParse(deadline);

    if (deadLineParsed == null) {
      return CertificateStatus.invalidDeadline;
    }

    if (currentDate.isAfter(deadLineParsed)) {
      return CertificateStatus.expired;
    }

    return deadLineParsed.difference(currentDate).inDays <= 30
        ? CertificateStatus.expiringSoon
        : CertificateStatus.valid;
  }

  bool canEmitInvoice() {
    final status = getInvoiceStatus();
    return status == CertificateStatus.valid;
  }

  String get certificateTitle {
    final status = getInvoiceStatus();
    switch (status) {
      case CertificateStatus.valid:
        return 'Certificado Digital Válido';
      case CertificateStatus.expiringSoon:
        return 'Seu certificado digital está vencendo. Renove agora facilmente.';
      case CertificateStatus.expired:
        return 'Seu certificado digital venceu. Renove agora facilmente.';
      case CertificateStatus.notFound:
        return 'Certificado Digital não encontrado';
      case CertificateStatus.invalidDeadline:
        return 'Data de Validade Inválida';
    }
  }

  bool get canSeeCertificateButton {
    final status = getInvoiceStatus();
    return status == CertificateStatus.expiringSoon ||
        status == CertificateStatus.expired ||
        status == CertificateStatus.notFound ||
        status == CertificateStatus.invalidDeadline;
  }

  String get certificateDescription {
    final status = getInvoiceStatus();
    switch (status) {
      case CertificateStatus.valid:
        return 'Seu certificado digital está válido e pronto para uso.';
      case CertificateStatus.expiringSoon:
        return 'Seu certificado digital está expirando. Não corra o risco de ficar sem emitir Notas Fiscais, é só agendar a renovação rapidinho por aqui!';
      case CertificateStatus.expired:
        return 'Seu certificado digital expirou, e isso impede que você emita Notas Fiscais. Mas não se preocupe, é só agendar rapidinho por aqui.';
      case CertificateStatus.notFound:
        return 'Certificado Digital não Encontrado. Verifique suas informações.';
      case CertificateStatus.invalidDeadline:
        return 'Data de Validade Inválida. Verifique suas informações.';
    }
  }

  AsyncResult<Unit> _getInvoiceList(int page, DateTime date) async {
    final documentNumber = _userProfile.enterprises.first.documentNumber;
    if (documentNumber == null) {
      return Failure(Exception('CNPJ não encontrado'));
    }
    final response = await _getInvoiceListUseCase.execute(
      page: page,
      pageSize: 20,
      documentNumber: documentNumber,
      date: date,
    );

    return response.fold(
      (invoices) {
        final isLastPage = invoices.length < 20;
        if (isLastPage) {
          pagingController.appendLastPage(invoices);
        } else {
          final nextPageKey = page + 1;
          pagingController.appendPage(invoices, nextPageKey);
        }

        notifyListeners();
        return const Success(unit);
      },
      (error) {
        notifyListeners();
        return Failure(error);
      },
    );
  }

  AsyncResult<Unit> _getAllowedCities() async {
    final documentNumber = _userProfile.enterprises.first.documentNumber;
    if (documentNumber == null) {
      return Failure(Exception('CNPJ não encontrado'));
    }
    final response = await _getAllowedCitiesRepository.getAllowedCities(
      documentNumber.replaceAll(RegExp(r'\D'), ''),
    );

    return response.fold(
      (cities) {
        _canChangeServiceCity = cities.allowChange;
        _allowedCities = cities.cities;
        notifyListeners();
        return const Success(unit);
      },
      (error) {
        _canChangeServiceCity = false;
        _allowedCities = [];
        notifyListeners();
        return Failure(error);
      },
    );
  }

  AsyncResult<Unit> _getMostRecentInvoices() async {
    final documentNumber = _userProfile.enterprises.first.documentNumber;
    if (documentNumber == null) {
      return Failure(Exception('CNPJ não encontrado'));
    }
    final response =
        await _mostRecentIssueInvoiceRepository.execute(documentNumber);

    return response.fold(
      (invoice) {
        _mostRecentInvoice = invoice;
        notifyListeners();
        return const Success(unit);
      },
      (error) {
        notifyListeners();
        return Failure(error);
      },
    );
  }
}
