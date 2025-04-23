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
          title: const Text(
            'Simulador de Impostos',
            style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w600,
                fontSize: 16), //colocar tipografia
          ),
        ),
              body: const TaxSimulatorBody(),
              bottomNavigationBar: AnimatedPadding(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOut,
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom > 0
                      ? MediaQuery.of(context).viewInsets.bottom +
                          Tokens.spacing.s16
                      : Tokens.spacing.s52,
                  left: Tokens.spacing.s32,
                  right: Tokens.spacing.s32,
                  top: Tokens.spacing.s16,
                ),
                child: const SimulatorButton(),
              ));
        });
  }
}

class TaxSimulatorBody extends StatelessWidget {
  const TaxSimulatorBody({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<TaxSimulatorViewModel>();

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: EdgeInsets.all(Tokens.spacing.s16),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Entenda quanto você vai pagar de tributos.',
                      style: Tokens.typography.heading01Bold,
                    ),
                    SizedBox(height: Tokens.spacing.s16),
                    TextField(
                      controller: vm.incomeController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        enabledBorder: UnderlineInputBorder(
                          borderSide:
                              BorderSide(color: Tokens.colors.neutral.s400),
                        ),
                        hintText: 'R\$ 0,00',
                        hintStyle: TextStyle(color: Tokens.colors.neutral.s400),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                              color: Tokens.colors.brand.s700, width: 2),
                        ),
                        suffixIcon: Icon(
                          Icons.mode_edit_outline_rounded,
                          color: Tokens.colors.neutral.s400,
                        ),
                      ),
                    ),
                    SizedBox(height: Tokens.spacing.s8),
                    Text(
                      'Informe seu faturamento e veja quanto você pagaria em tributos.',
                      style: TextStyle(
                        color: Tokens.colors.neutral.s600,
                        fontSize: 12,
                      ),
                    ),
                    SizedBox(height: Tokens.spacing.s16),

                    // Exemplo:
                    // if (vm.shouldShowMiddleContent) YourWidget(),

                    const SimulatorHelper(),
                  ],
                ),
              ),
            ),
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
