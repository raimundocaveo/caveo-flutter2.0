import '../../../../support/extensions/date_time_formatter.dart';
import '../../domain/value-object/invoice_status.dart';
import 'invoice_city.dart';
import 'service_provider.dart';
import 'service_recipient.dart';

class InvoiceDetail {
  final String id;
  final String description;
  final double amount;
  final ServiceProvider serviceProvider;
  final ServiceRecipient serviceRecipient;
  final InvoiceStatusValueObject status;
  final InvoiceServiceLocation cityDetail;
  final int sendCommunicationAttempt;
  final DateTime? expectedDate;
  final String? pdfFileUrl;
  final String? xmlFileUrl;
  final String? ranfsFileUrl;

  InvoiceDetail({
    required this.serviceProvider,
    required this.serviceRecipient,
    required this.id,
    required this.description,
    required this.amount,
    required this.status,
    required this.expectedDate,
    required this.cityDetail,
    required this.sendCommunicationAttempt,
    this.pdfFileUrl,
    this.xmlFileUrl,
    this.ranfsFileUrl,
  });

  String formatedExpectedDate() {
    if (expectedDate == null) return 'Data não disponível';
    try {
      final date = DateTime.parse(expectedDate!.toIso8601String());
      return date.toFormattedString(DateFormatType.shortDisplay);
    } on Object catch (_) {
      return expectedDate?.toIso8601String() ?? 'Data não disponível';
    }
  }
}
