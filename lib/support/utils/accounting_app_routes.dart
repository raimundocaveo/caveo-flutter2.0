class AccountingAppRoutes {
  static const String invoice = 'invoice';
  static const String invoiceValue = 'invoice/value';
  static const String invoiceDescription = 'invoice/description';
  static const String invoiceReview = 'invoice/review';
  static const String invoiceEditReview = 'invoice/edit/review';
  static const String invoiceIssueDate = 'invoice/issue-date';
  static const String invoiceDuplicateReview = 'invoice/duplicate/review';
  static const String invoiceDetail = 'invoice/detail';
  static const String loadingCreatingInvoice = 'invoice/loading';
  static const String error = 'error';
  static const String payer = 'payer';
  static const String businessPayer = 'business/payer';
  static const String personalPayer = 'personal/payer';
  static const String businessPayerResume = 'business/payer/resume';
  static const String businessPayerEmail = 'business/payer/email';
  static const String businessPayerFeedback = 'business/payer/feedback';
  static const String businessPayerEditEmail = 'business/payer/edit/email';

  static const String naturalPersonPayerData = 'personal/payer/data';
  static const String naturalPersonPayerAddress = 'personal/payer/address';
  static const String naturalPersonPayerResume = 'personal/payer/resume';
  static const String naturalPersonPayerFeedback = 'personal/payer/feedback';
  static const String naturalPersonPayerEdit = 'personal/payer/edit';

  static const String serviceProvisionCity = 'service/provision/city';
  static const String serviceProvisionAddressAllowed =
      'service/provision/cities/allowed';
  static const String updateBusinessPayer = 'business/payer/update';
}
