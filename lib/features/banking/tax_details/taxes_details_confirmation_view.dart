import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../shared/components/rounded_button.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';

abstract class TaxDetailViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  String get amount;
  String get issuer;
  String get dueDate;
  String get barcode;

  Future<void> reloadData();
  void onTapNext();
  void copyBarcodeToClipboard();
}

class TaxDetailView extends StatelessWidget {
  final TaxDetailViewModelProtocol viewModel;

  const TaxDetailView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: viewModel,
      child: DefaultNewScaffold(
        title: 'Detalhes Do Impostos',
        body: RefreshIndicator(
          onRefresh: () => viewModel.reloadData(),
          child: LayoutBuilder(
            builder: (_, constraints) {
              return AnimatedBuilder(
                animation: viewModel,
                builder: (_, __) {
                  if (viewModel.isLoading) return const LoadingPlaceholder();

                  return Consumer<TaxDetailViewModelProtocol>(
                    builder: (context, viewModel, _) {
                      return Stack(
                        children: [
                          ListView(
                            padding:
                                const EdgeInsets.only(bottom: 80.0, top: 22.0),
                            children: [
                              _buildDetailRow(
                                icon: Icons.attach_money,
                                label: 'Valor',
                                value: viewModel.amount,
                              ),
                              const Divider(),
                              _buildDetailRow(
                                icon: Icons.account_balance,
                                label: 'Emissor',
                                value: viewModel.issuer,
                              ),
                              const Divider(),
                              _buildDetailRow(
                                icon: Icons.calendar_today,
                                label: 'Vencimento',
                                value: viewModel.dueDate,
                              ),
                              const Divider(),
                              _buildBarcodeRow(viewModel),
                            ],
                          ),
                          Positioned(
                            bottom: 32.0,
                            left: 16.0,
                            right: 16.0,
                            child: RoundedButton(
                              onPressed: viewModel.onTapNext,
                              label: 'Pagar com Saldo da Conta',
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey),
          const SizedBox(width: 12.0),
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          const Spacer(),
          Text(value, style: const TextStyle(color: Colors.black54)),
        ],
      ),
    );
  }

  Widget _buildBarcodeRow(TaxDetailViewModelProtocol viewModel) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Código de Barras',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8.0),
          Container(
            padding: const EdgeInsets.all(12.0),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.blue, width: 1.0),
              borderRadius: BorderRadius.circular(8.0),
              color: Colors.blue[50],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    viewModel.barcode,
                    style: const TextStyle(color: Colors.blue),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.copy, color: Colors.blue),
                  onPressed: viewModel.copyBarcodeToClipboard,
                ),
              ],
            ),
          ),
          const SizedBox(height: 8.0),
          const Text(
            '*Copie aqui e pague no seu banco.',
            style: TextStyle(fontSize: 12.0, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
