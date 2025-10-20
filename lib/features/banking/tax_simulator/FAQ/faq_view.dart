import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/alert/alert.dart';
import '../../../../support/components/default_new_scaffold.dart';
import '../../../../support/placeholders/loading_placeholder.dart';
import '../../../../support/utils/constants.dart';
import '../../../../support/utils/svg_viewer.dart';
import '../tax_simulator_view.dart';
import '../tax_simulator_view_model.dart';
import 'components/contact_button_viewmodel.dart';
import 'how_to_pay_screen.dart';
import 'taxes_billing_date_screen.dart';
import 'taxes_explanation_screen.dart';

class FaqPage extends StatelessWidget {
  final TaxSimulatorViewModel viewModel;
  const FaqPage({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      title: 'Dúvidas frequentes',
      body: FaqBody(viewModel: viewModel),
    );
  }
}

class FaqBody extends StatefulWidget {
  final TaxSimulatorViewModel viewModel;
  const FaqBody({super.key, required this.viewModel});

  @override
  State<FaqBody> createState() => _FaqBodyState();
}

class _FaqBodyState extends State<FaqBody> {
  @override
  void initState() {
    super.initState();

    widget.viewModel.getUserProfileCommand.execute();
  }

  @override
  void dispose() {
    widget.viewModel.getUserProfileCommand.reset();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.viewModel.getUserProfileCommand,
      builder: (context, _) {
        if (widget.viewModel.getUserProfileCommand.value.isRunning) {
          return const Center(child: LoadingPlaceholder());
        }

        return GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Visibility(
                    visible: widget.viewModel.isNationalSimpleOptant,
                    child: const SimulatorButton(),
                  ),
                  SizedBox(height: Tokens.spacing.s32),
                  const Title(),
                  SizedBox(height: Tokens.spacing.s12),
                  const QuestionList(),
                ],
              ),
            ));
      },
    );
  }
}

class SimulatorButton extends StatelessWidget {
  const SimulatorButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s20),
        child: GestureDetector(
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const TaxSimulatorPage()),
            );
          },
          child: Alert(
            type: AlertType.success,
            body: Row(
              children: [
                SvgViewer(
                  assetPath: Constants.calculatorIcon,
                  color: Tokens.colors.neutralDark.s500,
                  width: 25,
                  height: 25,
                ),
                SizedBox(width: Tokens.spacing.s12),
                Text(
                  'Ir para simulador de tributos',
                  style: Tokens.typography.paragraph01Medium.copyWith(
                    color: Tokens.colors.neutralDark.s500,
                  ),
                ),
                const Spacer(),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: Tokens.colors.neutralDark.s500,
                ),
              ],
            ),
          ),
        ));
  }
}

class Title extends StatelessWidget {
  const Title({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SvgViewer(
            assetPath: Constants.caveoAccent,
            width: 20,
            height: 7,
          ),
          SizedBox(height: Tokens.spacing.s8),
          Text(
            'Principais dúvidas',
            style: Tokens.typography.heading02Medium.copyWith(
              color: Tokens.colors.neutralDark.s500,
            ),
          ),
        ],
      ),
    );
  }
}

class QuestionList extends StatelessWidget {
  const QuestionList({super.key});

  void _navigateTo(BuildContext context, Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ContactButtonViewModel>();

    return Column(
      children: [
        SizedBox(height: Tokens.spacing.s12),
        _QuestionItem(
          icon: Constants.percentIcon,
          title:
              'Como funcionam os impostos que devo pagar usando a minha empresa?',
          onTap: () => _navigateTo(context, const TaxesExplanationScreen()),
        ),
        SizedBox(height: Tokens.spacing.s12),
        Divider(height: 1, thickness: 1, color: Tokens.colors.neutral.s200),
        SizedBox(height: Tokens.spacing.s8),
        _QuestionItem(
          icon: Constants.paymentsBudgetIcon,
          title: 'Por que o imposto no 1º mês é mais alto?',
          onTap: () => _navigateTo(context, const TaxesBillingDateScreen()),
        ),
        SizedBox(height: Tokens.spacing.s8),
        Divider(height: 1, thickness: 1, color: Tokens.colors.neutral.s200),
        SizedBox(height: Tokens.spacing.s8),
        _QuestionItem(
          icon: Constants.indefiniteIcon,
          title: 'Como eu pago meus impostos?',
          onTap: () => _navigateTo(context, const HowToPayScreen()),
        ),
        SizedBox(height: Tokens.spacing.s8),
        Divider(height: 1, thickness: 1, color: Tokens.colors.neutral.s200),
        SizedBox(height: Tokens.spacing.s8),
        _QuestionItem(
          icon: Constants.refreshIcon,
          title: 'Outros',
          onTap: () => vm.helpCommand.execute(),
        ),
      ],
    );
  }
}

class _QuestionItem extends StatelessWidget {
  final String icon;
  final String title;
  final VoidCallback onTap;

  const _QuestionItem({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s20),
        child: ListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s8),
          leading: SvgViewer(
            assetPath: icon,
            width: 25,
            height: 25,
          ),
          title: Text(title, style: Tokens.typography.paragraph01Regular),
          trailing: Icon(
            Icons.arrow_forward_ios,
            size: 16,
            color: Tokens.colors.neutral.s400,
          ),
          onTap: onTap,
        ));
  }
}
