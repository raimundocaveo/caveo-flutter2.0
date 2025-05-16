import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../api/design-system/tokens.dart';
import '../use_cases/tax_simulator_use_case.dart';
import './tax_simulator_view_model.dart';
import 'FAQ/faq_view.dart';

class TaxSimulatorPage extends StatelessWidget {
  const TaxSimulatorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<TaxSimulatorViewModel>(
        create: (context) => TaxSimulatorViewModel(),
        builder: (context, child) {
          return Scaffold(
            appBar: AppBar(
              leading: IconButton(
                icon: Icon(
                  Icons.arrow_back,
                  color: Tokens.colors.brand.s800,
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
              title: Text(
                'Simulador de Impostos',
                style: Tokens.typography.heading02Bold.copyWith(
                  color: Colors.black,
                ),
              ),
            ),
            body: const TaxSimulatorBody(),
            floatingActionButton: Padding(
              padding: EdgeInsets.only(left: Tokens.spacing.s32),
              child: const SimulatorButton(),
            ),
          );
        });
  }
}

class TaxSimulatorBody extends StatelessWidget {
  const TaxSimulatorBody({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<TaxSimulatorViewModel>();
    final result = vm.result;

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IncomeInputSection(controller: vm.incomeController),
            SizedBox(height: Tokens.spacing.s8),
            if (result != null && vm.shouldShowResult)
              TaxesDetails(result: result),
            SizedBox(height: Tokens.spacing.s24),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: SimulatorHelper(),
            ),
          ],
        ),
      ),
    );
  }
}

class SimulatorHelper extends StatelessWidget {
  const SimulatorHelper({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Esta é apenas uma simulação!',
          style: Tokens.typography.paragraph01Medium,
          textAlign: TextAlign.left,
        ),
        Text(
          'Esta é apenas uma estimativa dos valores a pagar. O cálculo é aproximado e nenhuma informação é enviada para terceiros.',
          style: Tokens.typography.paragraph01Regular.copyWith(
            color: Tokens.colors.neutral.s500,
          ),
          textAlign: TextAlign.left,
        ),
        SizedBox(
          height: Tokens.spacing.s24,
        ),
        Center(
            child: TextButton(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const FaqPage()),
            );
          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.help_outline,
                size: 16,
                color: Tokens.colors.neutral.s600,
              ),
              SizedBox(width: Tokens.spacing.s4),
              Text(
                'Dúvidas frequentes',
                style: Tokens.typography.paragraph01Regular.copyWith(
                  color: Tokens.colors.neutral.s600,
                ),
              ),
            ],
          ),
)
          ),
        const SizedBox(height: 100),
      ],
    );
  }
}

class SimulatorButton extends StatelessWidget {
  const SimulatorButton({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<TaxSimulatorViewModel>();
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: vm.isButtonEnabled
            ? () {
                vm.simulateTax();
              }
            : null,
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.all(Tokens.spacing.s16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
          elevation: vm.isButtonEnabled ? 2 : 0,
          backgroundColor: Tokens.colors.brand.s700,
          foregroundColor: Colors.white,
          disabledBackgroundColor: Tokens.colors.neutral.s200,
        ),
        child: vm.isLoading
            ? const CircularProgressIndicator()
            : const Text(
          'Fazer simulação',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

class IncomeInputSection extends StatelessWidget {
  final TextEditingController controller;

  const IncomeInputSection({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<TaxSimulatorViewModel>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Faça a simulação de quanto você vai pagar de tributos este mês:',
          style: Tokens.typography.heading01Bold,
        ),
        SizedBox(height: Tokens.spacing.s16),
        TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Tokens.colors.neutral.s400),
            ),
            hintText: 'R\$ 0,00',
            hintStyle: TextStyle(color: Tokens.colors.neutral.s400),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                color: (vm.isIncomeTooLow && vm.hasUserStartedTyping)
                    ? Tokens.colors.error.s500
                    : Tokens.colors.brand.s700,
                width: 2,
              ),
            ),
            suffixIcon: Icon(
              Icons.mode_edit_outline_rounded,
              color: Tokens.colors.neutral.s400,
            ),
          ),
        ),
        SizedBox(height: Tokens.spacing.s8),
        if (vm.isIncomeTooLow && vm.hasUserStartedTyping)
          Text(
            'O valor mínimo é R\$ 177,64',
            style: Tokens.typography.paragraph01Regular.copyWith(
              color: Tokens.colors.error.s500,
            ),
          )
        else
        Text(
          'É só informar a previsão de qual será o seu faturamento.',
            style: Tokens.typography.paragraph01Regular.copyWith(
              color: Tokens.colors.neutral.s600,
            ),
        ),
        SizedBox(height: Tokens.spacing.s8),
        
      ],
    );
  }
}

class BottomSheetHelper {
  static void showSimpleBottomSheet({
    required BuildContext context,
    required TextSpan titleSpan,
    required String message,
  }) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      backgroundColor: Colors.white,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(28, 16, 28, 40),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: const Icon(
                    Icons.close,
                    size: 20,
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
              RichText(
                text: titleSpan,
              ),
              SizedBox(height: Tokens.spacing.s8),
              Text(
                message,
                style: Tokens.typography.paragraph01Regular.copyWith(
                  color: Tokens.colors.neutral.s500,
                  height: 1.2,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class TaxesDetails extends StatelessWidget {
  final TaxSimulateResponse result;
  const TaxesDetails({
    required this.result,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<TaxSimulatorViewModel>();

    final totalValue = vm.formatCurrency(result.value);
    final netIncome = vm.formatCurrency(result.netIncome);
    final totalTaxes = vm.formatCurrency(result.totalTaxes);
    final das = vm.formatCurrency(result.das);
    final inss = vm.formatCurrency(result.inss + result.irrf);
    final percentage = (result.taxPercentage * 100).toStringAsFixed(2);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: Tokens.spacing.s16),
          child: Text(
            'Detalhes da Simulação',
            style: Tokens.typography.heading02Bold,
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Tokens.colors.neutral.s50,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: <Widget>[
              ListTile(
                leading: Icon(Icons.attach_money_rounded,
                    color: Tokens.colors.neutral.s500),
                title: Text('Total bruto',
                    style: Tokens.typography.paragraph01Regular.copyWith(
                      color: Tokens.colors.neutral.s500,
                    )),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      totalValue,
                      style: Tokens.typography.paragraph01Medium,
                    ),
                    const SizedBox(width: 30),
                  ],
                ),
              ),
              ListTile(
                leading: Icon(Icons.savings_outlined,
                    color: Tokens.colors.neutral.s500),
                title: Text('Total líquido',
                    style: Tokens.typography.paragraph01Regular.copyWith(
                      color: Tokens.colors.neutral.s500,
                    )),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      netIncome,
                      style: Tokens.typography.paragraph01Medium,
                    ),
                    const SizedBox(width: 30),
                  ],
                ),
              ),
              CustomExpansionTile(
                  totalTaxes: totalTaxes,
                  das: das,
                  inss: inss,
                  percentage: percentage),
            ],
          ),
        ),
      ],
    );
  }
}

class CustomExpansionTile extends StatefulWidget {
  final String totalTaxes;
  final String das;
  final String inss;
  final String percentage;

  const CustomExpansionTile({
    Key? key,
    required this.totalTaxes,
    required this.das,
    required this.inss,
    required this.percentage,
  }) : super(key: key);

  @override
  _CustomExpansionTileState createState() => _CustomExpansionTileState();
}

class _CustomExpansionTileState extends State<CustomExpansionTile> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      initiallyExpanded: true,
      onExpansionChanged: (bool expanded) {
        setState(() {
          _isExpanded = expanded;
        });
      },
      leading: Icon(Icons.receipt_long, color: Colors.grey[700]),
      title: Text(
        'Total de tributos',
        style: Tokens.typography.paragraph01Regular.copyWith(
          color: Tokens.colors.neutral.s500,
        ),
      ),
      trailing: Padding(
        padding: const EdgeInsets.all(0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.totalTaxes,
              style: Tokens.typography.paragraph01Medium,
            ),
            const SizedBox(width: 18.0),
            Icon(
              _isExpanded ? Icons.remove : Icons.add,
              size: 20,
              color: Tokens.colors.neutral.s400,
            ),
          ],
        ),
      ),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(58.0, 0, 11, 12),
          child: Column(
            children: [
              _buildDetailRow(
                'DAS',
                widget.das,
                const IconHelper(
                  titleBlack: 'Atrasar o pagamento do DAS ',
                  titleColored: 'aumenta seus tributos!',
                  message:
                      'O DAS reúne vários impostos do Simples Nacional em um só. Se não for pago dentro do vencimento, a alíquota pode aumentar e o valor também. Pague seu DAS em dia para garantir a regularidade da sua empresa.',
                ),
              ),
              _buildDetailRow(
                'INSS',
                widget.inss,
                const IconHelper(
                  titleBlack: 'Se não pagar INSS, ',
                  titleColored: 'você perde dinheiro!',
                  message:
                      'O INSS garante benefícios como a aposentadoria. Sem o seu pagamento, o DAS aumenta e você vai pagar um valor bem maior por mês sem ter nenhum benefício.',
                ),
              ),
              _buildDetailRow(
                'Carga tributária',
                '${widget.percentage}%',
                const IconHelper(
                  titleBlack: 'Atraso no pagamento pode ',
                  titleColored: 'aumentar sua carga tributária!',
                  message:
                      'Seus tributos em dia garantem que sua empresa esteja regular e que você não leve sustos com juros e multas.',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

Widget _buildDetailRow(String label, String value, Widget iconHelper) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        label,
        style: Tokens.typography.paragraph02Regular.copyWith(
          color: Tokens.colors.neutral.s500,
        ),
      ),
      Row(
        children: [
          Text(
            value,
            style: Tokens.typography.paragraph02Bold.copyWith(
              color: Colors.black,
            ),
          ),
          const SizedBox(width: 4),
          iconHelper,
        ],
      ),
    ],
  );
}

class IconHelper extends StatelessWidget {
  final String titleBlack;
  final String titleColored;
  final String message;

  const IconHelper({
    super.key,
    required this.titleBlack,
    required this.titleColored,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        Icons.help_outline,
        color: Tokens.colors.neutral.s500,
      ),
      onPressed: () {
        BottomSheetHelper.showSimpleBottomSheet(
          context: context,
          titleSpan: TextSpan(
            style: Tokens.typography.heading02Bold,
            children: [
              TextSpan(
                text: titleBlack,
                style: const TextStyle(color: Colors.black),
              ),
              TextSpan(
                text: titleColored,
                style: TextStyle(color: Tokens.colors.brand.s500),
              ),
            ],
          ),
          message: message,
        );
      },
    );
  }
}
