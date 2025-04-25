import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../api/design-system/tokens.dart';
import './tax_simulator_view_model.dart';

class TaxSimulatorPage extends StatelessWidget {
  const TaxSimulatorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<TaxSimulatorViewModel>(
        create: (context) => TaxSimulatorViewModel(),
        builder: (context, child) {
          return Scaffold(
            resizeToAvoidBottomInset: false,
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
          );
        });
  }
}

class TaxSimulatorBody extends StatelessWidget {
  const TaxSimulatorBody({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<TaxSimulatorViewModel>();
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Stack(
            children: [
              // Background content: scrollable with input + result + spacer
              Positioned.fill(
                child: Column(
                  children: [
                    Expanded(
                      child:
                          NotificationListener<SizeChangedLayoutNotification>(
                        onNotification: (_) => true,
                        child: SizeChangedLayoutNotifier(
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 24),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                IncomeInputSection(
                                    controller: vm.incomeController),
                                const SizedBox(height: 24),
                                // if (vm.shouldShowResult)
                                if (true)
                                  const TaxesDetails(), // <- with ExpansionTile
                                const SizedBox(
                                    height: 160), // Spacer for button
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    const Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: SimulatorHelper(),
                    ),
                  ],
                ),
              ),

              // Floating button
              AnimatedPositioned(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOut,
                left: 16,
                right: 16,
                bottom: bottomInset > 0 ? bottomInset + 16 : 170,
                child: const SimulatorButton(),
              ),
            ],
          );
        },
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
          child: InkWell(
            onTap: () {
              // Ação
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
          ),
        ),
        SizedBox(height: Tokens.spacing.s24),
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
                // Ação ao clicar (pode chamar um método do ViewModel, navegar, etc)
              }
            : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: vm.isButtonEnabled
              ? Tokens.colors.brand.s700
              : Tokens.colors.neutral.s300,
          foregroundColor:
              vm.isButtonEnabled ? Colors.white : Tokens.colors.neutral.s600,
          padding: EdgeInsets.all(Tokens.spacing.s16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
          elevation: vm.isButtonEnabled ? 2 : 0,
        ),
        child: const Text(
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
              borderSide: BorderSide(color: Tokens.colors.brand.s700, width: 2),
            ),
            suffixIcon: Icon(
              Icons.mode_edit_outline_rounded,
              color: Tokens.colors.neutral.s400,
            ),
          ),
        ),
        SizedBox(height: Tokens.spacing.s8),
        Text(
          'É só informar a previsão de qual será o seu faturamento.',
          style: TextStyle(
            color: Tokens.colors.neutral.s600,
            fontSize: 12,
          ),
        ),
        SizedBox(height: Tokens.spacing.s16),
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

  const TaxesDetails({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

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
                      'R\$ 100,00',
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
                      'R\$ 250,00',
                      style: Tokens.typography.paragraph01Medium,
                    ),
                    const SizedBox(width: 30),
                  ],
                ),
              ),
              CustomExpansionTile(),
            ],
          ),
        ),
      ],
    );
  }
}

class CustomExpansionTile extends StatefulWidget {
  @override
  _CustomExpansionTileState createState() => _CustomExpansionTileState();
}

class _CustomExpansionTileState extends State<CustomExpansionTile> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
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
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'R\$ 250,00',
            style: Tokens.typography.paragraph01Medium,
          ),
          const SizedBox(width: 8),
          Icon(
            _isExpanded ? Icons.remove : Icons.add,
            size: 20,
            color: Tokens.colors.neutral.s400,
          ),
        ],
      ),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(58.0, 0, 0, 12),
          child: Column(
            children: [
              _buildDetailRow(
                'DAS',
                'R\$ 100,00',
                const IconHelper(
                  titleBlack: 'Atrasar o pagamento do DAS ',
                  titleColored: 'aumenta seus tributos!',
                  message:
                      'O DAS reúne vários impostos do Simples Nacional em um só. Se não for pago dentro do vencimento, a alíquota pode aumentar e o valor também. Pague seu DAS em dia para garantir a regularidade da sua empresa.',
                ),
              ),
              _buildDetailRow(
                'INSS',
                'R\$ 80,00',
                const IconHelper(
                  titleBlack: 'Se não pagar INSS, ',
                  titleColored: 'você perde dinheiro!',
                  message:
                      'O INSS garante benefícios como a aposentadoria. Sem o seu pagamento, o DAS aumenta e você vai pagar um valor bem maior por mês sem ter nenhum benefício.',
                ),
              ),
              _buildDetailRow(
                'Carga tributária',
                '9,17%',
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
            style: Tokens.typography.paragraph01Medium.copyWith(
              color: Tokens.colors.neutral.s500,
            ),
          ),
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
      icon: const Icon(Icons.info_outline),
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
