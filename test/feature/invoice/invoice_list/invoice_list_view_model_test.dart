import 'package:caveo/features/invoice/invoice_list/invoice_list_view_model.dart';
import 'package:caveo/features/invoice/models/monthly_invoice.dart';
import 'package:caveo/models/server_error.dart';
import 'package:caveo/shared/models/myself_model.dart';
import 'package:flutter_test/flutter_test.dart';

import 'mocks/get_invoice_by_month_use_case_mock.dart';
import 'mocks/profile_use_case_mock.dart';
import 'mocks/stop_billing_use_case_mock.dart';

void main() {
  final invoiceListMock = MonthlyInvoice.fromMap({
    'mes': 12,
    'ano': 2023,
    'total': 123,
    'qtde_servico': 12,
    'valor': 234.6,
  });

  final profileMock = Myself.fromJson({
    'id': 1,
    'crm': '1234123',
    'name': 'Gustavo',
    'phone': '',
    'enterprises': [
      {
        'isProducing': false,
        'name': 'Jera',
      }
    ],
  });

  late InvoiceListViewModel sut;
  late GetInvoiceByMonthUseCaseMock getInvoiceByMonthUseCaseMock;
  late StopBillingUseCaseMock stopBillingUseCaseMock;
  late ProfileUseCaseMock profileUseCaseMock;

  setUp(() {
    profileUseCaseMock = ProfileUseCaseMock();
    stopBillingUseCaseMock = StopBillingUseCaseMock();
    getInvoiceByMonthUseCaseMock = GetInvoiceByMonthUseCaseMock();

    sut = InvoiceListViewModel(
      stopBillingUseCase: stopBillingUseCaseMock,
      invoiceByMonthUseCase: getInvoiceByMonthUseCaseMock,
      profileUserCase: profileUseCaseMock,
    );
  });

  test('Test didTapInvoiceItem when invoked, expect invoke onTapInvoiceItem', () {
    var invokedOnTapInvoiceItem = 0;
    sut.onTapInvoiceItem = (_) => invokedOnTapInvoiceItem++;
    sut.didTapInvoiceItem({});

    expect(invokedOnTapInvoiceItem, 1);
  });

  test(
    'Test getInvoices when getInvoiceByMonthUseCase return success, expect InvoiceViewModels is not empty',
    () {
      final invoiceList = [invoiceListMock];
      getInvoiceByMonthUseCaseMock.invoiceList = invoiceList;

      sut.getInvoices();

      expect(sut.invoiceViewModels, isNotEmpty);
    },
  );

  test(
    'Test getInvoices when getInvoiceByMonthUseCase return failure, expect InvoiceViewModels is empty and error message is not null',
    () {
      late String errorMessage;
      getInvoiceByMonthUseCaseMock.error = ServerError(error: 'error');

      sut.onFailureGetMonthlyInvoices = (error) {
        errorMessage = error;
      };

      sut.getInvoices();

      expect(errorMessage, isNotNull);
      expect(sut.invoiceViewModels, isEmpty);
    },
  );

  test(
    'Test didTapRegisterInvoice when getProfile return success and isProducing is false, expect invoke showActivationModal',
    () {
      var invokedShowActivationModal = 0;
      final profile = profileMock;
      profileUseCaseMock.myself = profile;

      sut.showActivationModal = () {
        invokedShowActivationModal++;
      };

      sut.didTapRegisterInvoice();

      expect(invokedShowActivationModal, 1);
    },
  );
}
