import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../design-system/tokens.dart';
import '../../../../support/extensions/double_formatter.dart';
import '../../../home/home_factory.dart';
import '../../models/taxes.dart';
import '../list_taxes_view.dart';
import 'loading_view.dart';

void _navigateTo(BuildContext context, Widget page) {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => page),
  );
}

class DeactivateAutomaticPaymentPage extends StatelessWidget {
  final ListTaxesViewModelProtocol vm;
  const DeactivateAutomaticPaymentPage({super.key, required this.vm});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: Tokens.colors.brand.s900,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: DeactivateAutomaticPaymentBody(vm: vm),
      bottomSheet: BottomSheet(vm: vm),
    );
  }
}

class BottomSheet extends StatelessWidget {
  final ListTaxesViewModelProtocol vm;
  const BottomSheet({
    super.key,
    required this.vm,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        Tokens.spacing.s16,
        Tokens.spacing.s16,
        Tokens.spacing.s16,
        Tokens.spacing.s40,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ElevatedButton(
              onPressed: () => _handleConfirmPressed(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Tokens.colors.brand.s700,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(48),
              ),
              child: const Text('Confirmar')),
          SizedBox(height: Tokens.spacing.s16),
          ElevatedButton(
              onPressed: () => _navigateTo(
                    context,
                    ListTaxesView(viewModel: vm),
                  ),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(100),
                  side: BorderSide(
                    color: Tokens.colors.brand.s700,
                  ),
                ),
              ),
              child: Text(
                'Manter débito automatico',
                style: Tokens.typography.paragraph01Regular.copyWith(
                  color: Tokens.colors.brand.s700,
                ),
              )),
        ],
      ),
    );
  }

  Future _handleConfirmPressed(BuildContext context) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LoadingPage(
          future: vm.toggleAutomaticPayment(false),
          onSuccess: () => Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (_) => ListTaxesView(viewModel: vm),
            ),
            (route) => route.settings.name == HomeFactory.route,
          ),
          onError: () {
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                  content: Text('Erro ao desativar débito automático')),
            );
          },
        ),
      ),
    );
  }
}

class DeactivateAutomaticPaymentBody extends StatelessWidget {
  final ListTaxesViewModelProtocol vm;
  const DeactivateAutomaticPaymentBody({super.key, required this.vm});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(Tokens.spacing.s16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Você seguiu sem o débito automático',
                style: Tokens.typography.heading01Bold.copyWith(
                  height: 1.2,
                ),
              ),
              SizedBox(height: Tokens.spacing.s8),
              Text(
                'Você optou por não usar o débito automático — e tudo bem! A gente continua ao seu lado, avisando sobre prazos e facilitando seus pagamentos.',
                style: Tokens.typography.paragraph01Regular.copyWith(
                  color: Tokens.colors.neutral.s500,
                  height: 1.2,
                ),
              ),
              SizedBox(height: Tokens.spacing.s16),
              _renderList(vm)
            ],
          ),
        ),
      ),
    );
  }

  Widget _renderList(ListTaxesViewModelProtocol viewModel) {
    if (viewModel.pendingTaxes.isEmpty) {
      return _renderEmptyList();
    }

    final groupedTaxes = vm.pendingTaxes
        .whereType<BankingTaxes>()
        .fold<Map<BankingTaxStatus, List<BankingTaxes>>>(
      <BankingTaxStatus, List<BankingTaxes>>{},
      (map, tax) {
        map.putIfAbsent(tax.status, () => []).add(tax);
        return map;
      },
    );

    final sections = groupedTaxes.entries.toList().reversed.toList();

    return Container(
      decoration: BoxDecoration(
        color: Tokens.colors.neutral.s50,
        borderRadius: BorderRadius.circular(Tokens.borderRadius.r16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: List.generate(sections.length * 2 - 1, (sectionIndex) {
          if (sectionIndex.isEven) {
            final entry = sections[sectionIndex ~/ 2];
            return Padding(
              padding: EdgeInsets.all(Tokens.spacing.s16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _getStatusLabel(entry.key),
                    style: Tokens.typography.paragraph01Regular,
                  ),
                  SizedBox(height: Tokens.spacing.s8),
                  Column(
                    children: List.generate(entry.value.length * 2 - 1, (i) {
                      if (i.isEven) {
                        final tax = entry.value[i ~/ 2];
                        return TaxItem(tax: tax);
                      } else {
                        return Divider(
                          color: Tokens.colors.neutral.s200,
                        );
                      }
                    }),
                  ),
                ],
              ),
            );
          } else {
            return Divider(
              color: Tokens.colors.neutral.s200,
              height: Tokens.spacing.s4,
              thickness: 1,
            );
          }
        }),
      ),
    );
  }

  String _getStatusLabel(BankingTaxStatus status) {
    switch (status) {
      case BankingTaxStatus.paid:
        return 'Pagos';
      case BankingTaxStatus.pending:
        return 'Próximos vencimentos';
      case BankingTaxStatus.expired:
        return 'Tributos vencidos';
      default:
        return 'Outros';
    }
  }

  Widget _renderEmptyList() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Tokens.colors.neutral.s50,
        borderRadius: BorderRadius.circular(Tokens.borderRadius.r16),
      ),
      padding: EdgeInsets.all(Tokens.spacing.s16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Sem tributos pendentes no momento',
            style: Tokens.typography.paragraph01Regular.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: Tokens.spacing.s8),
          Text(
            'No momento, não há tributos a pagar. Fique atento: novos tributos serão exibidos da assim que estiverem disponíveis.',
            style: Tokens.typography.paragraph01Regular.copyWith(
              color: Tokens.colors.neutral.s500,
            ),
          ),
        ],
      ),
    );
  }
}

class TaxItem extends StatefulWidget {
  final BankingTaxes tax;

  const TaxItem({
    super.key,
    required this.tax,
  });

  @override
  TaxItemState createState() => TaxItemState();
}

class TaxItemState extends State<TaxItem> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${widget.tax.category.toUpperCase()} ⦁ ${getMonthString(widget.tax.month)} ${widget.tax.year}',
              style: Tokens.typography.paragraph01Regular.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              _renderDescriptionText(),
              style: widget.tax.status == BankingTaxStatus.expired
                  ? Tokens.typography.paragraph01Regular.copyWith(
                      color: Tokens.colors.error.s900,
                      fontSize: 12,
                    )
                  : Tokens.typography.paragraph01Regular.copyWith(
                      color: Tokens.colors.neutral.s500,
                      fontSize: 12,
                    ),
            ),
          ],
        ),
        const Spacer(),
        Text(
          widget.tax.value.toDouble().toMoney(),
          style: Tokens.typography.paragraph01Regular
              .copyWith(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  String _renderDescriptionText() {
    switch (widget.tax.status) {
      case BankingTaxStatus.paid:
        return 'Pago em ${widget.tax.paymentDate != null ? DateFormat('dd/MM/yyyy').format(widget.tax.paymentDate!) : ''}';
      case BankingTaxStatus.pending:
        return 'Vencimento em ${DateFormat('dd/MM/yyyy').format(widget.tax.deadline)}';
      case BankingTaxStatus.expired:
        return 'Venceu em ${DateFormat('dd/MM/yyyy').format(widget.tax.deadline)}';
      default:
        return 'Vencimento em ${DateFormat('dd/MM/yyyy').format(widget.tax.deadline)}';
    }
  }
}
