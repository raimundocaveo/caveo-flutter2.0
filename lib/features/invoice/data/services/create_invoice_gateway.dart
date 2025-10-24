import 'package:result_dart/result_dart.dart';
import '../../../../core/domain/entities/user_profile.dart';
import '../../../../shared/utils/datetime_util.dart';
import '../../domain/entities/invoice.dart';

class Payer {
  final String documentNumber;

  Payer({required this.documentNumber});

  Map<String, dynamic> toJson() {
    return {
      'documentNumber': documentNumber.replaceAll(RegExp(r'\D'), ''),
    };
  }
}

class ServiceTaker {
  final String documentNumber;

  ServiceTaker({required this.documentNumber});

  Map<String, dynamic> toJson() {
    return {
      'documentNumber': documentNumber.replaceAll(RegExp(r'\D'), ''),
    };
  }
}

class CreateInvoiceGatewayInput {
  final ServiceTaker serviceTaker;
  final Payer payer;
  final String uf;
  final String city;
  final String expectedDate;
  final double total;
  final String? description;
  final DateTime? previewReceivedAt;

  CreateInvoiceGatewayInput({
    required this.serviceTaker,
    required this.payer,
    required this.uf,
    required this.city,
    required this.expectedDate,
    required this.total,
    this.description,
    this.previewReceivedAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'uf': uf,
      'city': city,
      'expectedDate': expectedDate,
      'total': total,
      'description': description,
      'enterprise': serviceTaker.toJson(),
      'payer': payer.toJson(),
      'previewReceivedAt': previewReceivedAt?.toIsoDateString(),
    };
  }

  factory CreateInvoiceGatewayInput.fromEntity(
    UserProfile userProfile,
    InvoiceEntity invoice,
  ) {
    final serviceTakerDocumentNumber =
        userProfile.enterprises.first.documentNumber;

    if (serviceTakerDocumentNumber == null) {
      throw ArgumentError(
          'O documento da empresa prestadora de serviço não pode ser vazio');
    }

    return CreateInvoiceGatewayInput(
      serviceTaker: ServiceTaker(documentNumber: serviceTakerDocumentNumber),
      payer: Payer(documentNumber: invoice.payer.documentNumber),
      uf: invoice.serviceCity.uf,
      city: invoice.serviceCity.city,
      expectedDate: invoice.expectedDate.value.toIsoDateString(),
      total: invoice.amount.value,
      description: invoice.description.description,
      previewReceivedAt: invoice.previewReceivedAt,
    );
  }
}

class CreateInvoiceGatewayOutput {
  final int invoiceId;

  CreateInvoiceGatewayOutput({
    required this.invoiceId,
  });
}

abstract class CreateInvoiceGateway {
  AsyncResult<CreateInvoiceGatewayOutput> createInvoice(
    CreateInvoiceGatewayInput invoice,
  );
}

class CreateInvoiceGatewayError implements Exception {
  final String message;

  CreateInvoiceGatewayError(this.message);

  @override
  String toString() => message;
}
