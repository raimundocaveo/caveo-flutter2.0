import 'package:result_dart/result_dart.dart';
import '../../../../core/domain/entities/user_profile.dart';
import '../../../../shared/utils/datetime_util.dart';
import '../../domain/entities/invoice.dart';

class Payer {
  final String documentNumber;

  Payer({required this.documentNumber}) {
    if (documentNumber.length < 11) {
      throw ArgumentError('CPF deve ter 11 caracteres');
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'documentNumber': documentNumber,
    };
  }
}

class Enterprise {
  final String documentNumber;

  Enterprise({required this.documentNumber}) {
    if (documentNumber.length < 14) {
      throw ArgumentError('CNPJ must be 14 characters');
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'documentNumber': documentNumber,
    };
  }
}

class CreateInvoiceGatewayInput {
  final Enterprise enterprise;
  final Payer payer;
  final String uf;
  final String city;
  final String expectedDate;
  final double total;
  final String? description;

  CreateInvoiceGatewayInput({
    required this.enterprise,
    required this.payer,
    required this.uf,
    required this.city,
    required this.expectedDate,
    required this.total,
    this.description,
  });

  Map<String, dynamic> toJson() {
    return {
      'uf': uf,
      'city': city,
      'expectedDate': expectedDate,
      'total': total,
      'description': description,
      'enterprise': enterprise.toJson(),
      'payer': payer.toJson(),
    };
  }

  factory CreateInvoiceGatewayInput.fromEntity(
    UserProfile userProfile,
    InvoiceEntity invoice,
  ) {
    return CreateInvoiceGatewayInput(
      enterprise:
          Enterprise(documentNumber: invoice.payer.documentNumber.value),
      payer: Payer(documentNumber: userProfile.cpf),
      uf: 'SP',
      city: "São Paulo",
      expectedDate: invoice.issueDate.issueDate.toIsoDateString(),
      total: invoice.amount.value,
      description: invoice.description.description,
    );
  }
}

abstract class CreateInvoiceGateway {
  AsyncResult<Unit> createInvoice(
    CreateInvoiceGatewayInput invoice,
  );
}

class CreateInvoiceGatewayError implements Exception {
  final String message;

  CreateInvoiceGatewayError(this.message);

  @override
  String toString() => message;
}
