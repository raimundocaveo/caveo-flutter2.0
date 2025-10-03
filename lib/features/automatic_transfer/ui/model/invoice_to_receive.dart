import '../../../../support/extensions/double_formatter.dart';
import '../../data/model/invoice_to_receive_dto.dart';

class InvoiceToReceiveUiModel {
  final int id;
  final String total;
  final String expectedDate;
  final PayerUiModel payer;

  const InvoiceToReceiveUiModel({
    required this.id,
    required this.total,
    required this.expectedDate,
    required this.payer,
  });

  static InvoiceToReceiveUiModel fromDto(InvoiceToReceiveDTO dto) {
    return InvoiceToReceiveUiModel(
      id: dto.id,
      total: dto.total.toDouble().toMoney(),
      expectedDate: dto.expectedDate.split('-').reversed.join('/'),
      payer: PayerUiModel(
        name: dto.payer.name,
      ),
    );
  }
}

class PayerUiModel {
  final String name;

  const PayerUiModel({
    required this.name,
  });
}
