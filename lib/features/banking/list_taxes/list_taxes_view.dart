import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../design-system/tokens.dart';
import '../../../design-system/ui/button.dart';
import '../../../shared/utils/loading_notifier.dart';
import '../../../support/components/custom_sliding_segemented_control.dart'
    show CustomSegmentedControl;
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/extensions/widget_extension.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/remote_config/remote_config_provider.dart';
import '../../../support/remote_config/remote_config_values.dart';
import '../models/taxes.dart';
import '../tax_simulator/FAQ/faq_view.dart';
import '../tax_simulator/tax_simulator_view_model.dart';
import 'screens/automatic_payment_intro_view.dart';
import 'screens/deactivate_automatic_payment_view.dart';
import 'screens/tax_overdue_list_view.dart';
import 'screens/tax_paid_list_view.dart';
import 'screens/tax_pending_list_view.dart';

enum TaxesListEnum { emAberto, vencidos, pagos }

extension TaxesListEnumExtension on TaxesListEnum {
  String get label {
    switch (this) {
      case TaxesListEnum.emAberto:
        return 'Todos em Aberto';
      case TaxesListEnum.vencidos:
        return 'Vencidos';
      case TaxesListEnum.pagos:
        return 'Pagos';
    }
  }
}

abstract class ListTaxesViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  bool get isPayingTaxes;
  bool get isRecalculatingTaxes;
  TaxesListEnum get selectedSegment;
  List<BankingTaxes?> get overdueTaxes;
  List<BankingTaxes?> get pendingTaxes;
  List<BankingTaxes?> get paidTaxes;
  String get totalBalance;
  String get totalTaxesPaid;
  String get totalTaxesPending;
  String get totalTaxesPaidAndPending;
  String get monthName;
  bool get userHasActiveBankingAccount;
  bool get isAutomaticPaymentOn;
  bool get isTogglingAutomaticPayment;
  bool get shouldRedirectOnToggle;
  bool get isPaymentButtonVisible;
  Future<bool> toggleAutomaticPayment(bool value);

  LoadingNotifier get loadingNotifier;

  void setSelectedSegment(TaxesListEnum value);
  void onTapSelectMonth();
  void onPressTax(int taxId);
  Future<void> loadData();
  Future<void> recalculateTaxes();
  void alertRecalculateTaxes();
  Future<void> payPendingTaxes();
}

class ListTaxesView extends StatelessWidget {
  final ListTaxesViewModelProtocol viewModel;
  final RemoteConfigProviderProtocol remoteConfig =
      RemoteConfigProvider.instance;

  ListTaxesView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ListTaxesViewModelProtocol>.value(
      value: viewModel,
      child: DefaultNewScaffold(
        title: 'Tributos',
        body: RefreshIndicator(
          onRefresh: viewModel.loadData,
          child: AnimatedBuilder(
            animation: viewModel.loadingNotifier,
            builder: (_, _) {
              if (viewModel.isLoading) return const LoadingPlaceholder();

              return Consumer<ListTaxesViewModelProtocol>(
                builder: (context, viewModel, _) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                          left: Tokens.spacing.s20,
                          right: Tokens.spacing.s20,
                          top: Tokens.spacing.s20,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Total em aberto',
                              style: Tokens.typography.heading02Bold.copyWith(
                                color: Tokens.colors.neutralDark.s500,
                              ),
                            ),
                            Text(
                              viewModel.totalTaxesPending,
                              style: Tokens.typography.heading01Bold.copyWith(
                                color: Tokens.colors.neutralDark.s700,
                                fontSize: 32,
                              ),
                            ),
                            _renderValueInfoText(),
                            SizedBox(height: Tokens.spacing.s8),
                            _renderBalanceInfo().visibility(
                              viewModel.userHasActiveBankingAccount,
                            ),
                            const SizedBox(height: 4),
                            Transform.translate(
                              offset: const Offset(-11, 0),
                              child: Visibility(
                                visible: remoteConfig.getBoolean(
                                  RemoteConfigValues.automaticPayment.valueKey,
                                ),
                                child: const AutomaticPaymentSwitch(),
                              ),
                            ),
                            const SizedBox(height: 4),
                            _renderTotalPaidText(),
                            SizedBox(height: Tokens.spacing.s16),
                            Text(
                              'Tributos',
                              style: Tokens.typography.heading02Bold.copyWith(
                                color: Tokens.colors.neutralDark.s700,
                              ),
                            ),
                            SizedBox(height: Tokens.spacing.s8),
                            Transform.translate(
                              offset: const Offset(-8, 0),
                              child: SegmentedControls(viewModel: viewModel),
                            ),
                            SizedBox(height: Tokens.spacing.s16),
                          ],
                        ),
                      ),
                      Expanded(
                        child: ListView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          children: [_renderContent(viewModel.selectedSegment)],
                        ),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ),
        bottomSheet: Consumer<ListTaxesViewModelProtocol>(
          builder: (context, viewModel, _) {
            final isOn = viewModel.isAutomaticPaymentOn;
            return Container(
              decoration: BoxDecoration(color: Tokens.colors.neutralLight.s50),
              padding: EdgeInsets.fromLTRB(
                Tokens.spacing.s20,
                Tokens.spacing.s16,
                Tokens.spacing.s20,
                Tokens.spacing.s24,
              ),
              height: 160,
              width: double.infinity,
              child: Column(
                children: [
                  ButtonWidget(
                    onPressed: viewModel.payPendingTaxes,
                    text: isOn ? 'Adiantar pagamentos' : 'Pagar tributos',
                    isLoading: viewModel.isPayingTaxes || viewModel.isLoading,
                    isDisabled: viewModel.isPayingTaxes || viewModel.isLoading,
                  ).visibility(viewModel.isPaymentButtonVisible),
                  SizedBox(height: Tokens.spacing.s8),
                  faqButton(context),
                ],
              ),
            );
          },
        ),
        onTap: () {
          context.pop();
        },
      ),
    );
  }

  Widget faqButton(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(Tokens.spacing.s8),
      child: TextButton(
        style: TextButton.styleFrom(
          padding: EdgeInsets.zero,
          minimumSize: const Size(0, 0),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        onPressed: () {
          // FAQ é um modal simples, mantém MaterialPageRoute
          // pois não precisa estar no histórico de rotas do app
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => FaqPage(viewModel: TaxSimulatorViewModel()),
            ),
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
              'Entenda seus tributos',
              style: Tokens.typography.heading02Bold.copyWith(
                color: Tokens.colors.neutral.s600,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _renderValueInfoText() {
    if (viewModel.totalTaxesPaidAndPending == viewModel.totalTaxesPaid) {
      return const SizedBox();
    }
    return Text(
      '*Este valor não inclui juros e taxas dos tributos vencidos',
      style: Tokens.typography.paragraph02Regular.copyWith(
        color: Tokens.colors.neutralDark.s400,
      ),
    );
  }

  Widget _renderTotalPaidText() {
    if ((viewModel.totalTaxesPaidAndPending == viewModel.totalTaxesPaid) &&
        viewModel.totalTaxesPaidAndPending != 0.toDouble().toMoney()) {
      return RichText(
        text: TextSpan(
          text: '🎉 Você pagou todos seus tributos em aberto',
          style: Tokens.typography.paragraph02Regular.copyWith(
            color: Tokens.colors.brandGreen.s600,
          ),
        ),
      );
    }

    return const SizedBox();
  }

  Widget _renderBalanceInfo() {
    return Text(
      'Saldo em conta: ${viewModel.totalBalance}',
      style: Tokens.typography.paragraph01Medium.copyWith(
        color: Tokens.colors.neutralDark.s500,
      ),
    );
  }

  StatelessWidget _renderContent(TaxesListEnum selectedSegment) {
    switch (selectedSegment) {
      case TaxesListEnum.emAberto:
        return TaxPendingListView(viewModel: viewModel);
      case TaxesListEnum.vencidos:
        return TaxOverdueListView(viewModel: viewModel);
      case TaxesListEnum.pagos:
        return TaxPaidListView(viewModel: viewModel);
    }
  }

  bool actionVisibility(TaxesListEnum selectedSegment) {
    switch (selectedSegment) {
      case TaxesListEnum.emAberto:
        return viewModel.pendingTaxes.isNotEmpty;
      case TaxesListEnum.vencidos:
        return viewModel.overdueTaxes.isNotEmpty;
      case TaxesListEnum.pagos:
        return viewModel.paidTaxes.isNotEmpty;
    }
  }
}

class SegmentedControls extends StatelessWidget {
  final ListTaxesViewModelProtocol viewModel;

  const SegmentedControls({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return CustomSegmentedControl<TaxesListEnum>(
      groupValue: viewModel.selectedSegment,
      children: _buildSegmentChildren(),
      onValueChanged: _onValueChanged,
    );
  }

  Map<TaxesListEnum, Widget> _buildSegmentChildren() {
    return TaxesListEnum.values.asMap().map(
      (index, type) => MapEntry(
        type,
        Text(
          type.label,
          style: Tokens.typography.paragraph01Medium.copyWith(
            color: viewModel.selectedSegment == type
                ? Tokens.colors.brand.s700
                : Tokens.colors.neutral.s500,
          ),
        ),
      ),
    );
  }

  void _onValueChanged(TaxesListEnum? value) {
    if (value == null) return;

    viewModel.setSelectedSegment(value);
  }
}

class AutomaticPaymentSwitch extends StatelessWidget {
  const AutomaticPaymentSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ListTaxesViewModelProtocol>();
    final isFirstTime = viewModel.shouldRedirectOnToggle;
    final isOn = viewModel.isAutomaticPaymentOn;
    final isLoading = viewModel.isTogglingAutomaticPayment;

    return Row(
      children: [
        Transform.scale(
          scale: 0.8,
          child: Switch(
            value: isOn,
            onChanged: (_) => _handleToggle(context),
            activeThumbColor: isLoading
                ? Colors.blueGrey.shade200
                : Colors.white,
            activeTrackColor: isLoading
                ? Colors.blueGrey.shade400
                : Tokens.colors.brand.s700,
            inactiveThumbColor: isLoading
                ? Colors.blueGrey.shade200
                : Tokens.colors.brand.s700,
            inactiveTrackColor: isLoading
                ? Colors.blueGrey.shade600
                : Colors.white,
            trackOutlineColor: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return Colors.transparent;
              }
              return Tokens.colors.brand.s700;
            }),
          ),
        ),
        SizedBox(width: Tokens.spacing.s4),
        Text(
          isOn
              ? 'Débito automático ativo'
              : isFirstTime
              ? 'Ativar débito automático'
              : 'Reativar débito automático',
          style: Tokens.typography.paragraph01Medium.copyWith(
            color: Tokens.colors.brand.s700,
          ),
        ),
      ],
    );
  }

  void _handleToggle(BuildContext context) {
    final viewModel = context.read<ListTaxesViewModelProtocol>();
    if (viewModel.isTogglingAutomaticPayment) return;

    if (viewModel.shouldRedirectOnToggle) {
      // Usando Navigator.of(context).push para modal com estado
      // Este é o padrão correto para fluxos com viewModel
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => AutomaticPaymentIntroPage(vm: viewModel),
        ),
      );
      return;
    }

    final isActive = viewModel.isAutomaticPaymentOn;

    if (isActive) {
      DeactivateAutomaticPaymentModal.show(context: context, vm: viewModel);
    } else {
      viewModel.toggleAutomaticPayment(true);
    }
  }
}

class DeactivateAutomaticPaymentModal {
  static void show({
    required BuildContext context,
    required ListTaxesViewModelProtocol vm,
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
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                child: Container(
                  width: 55,
                  height: 3,
                  decoration: BoxDecoration(
                    color: Tokens.colors.neutral.s300,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
              SizedBox(height: Tokens.spacing.s12),
              Text(
                'Você quer desativar o seu débito automático de tributos? ',
                style: Tokens.typography.heading02Medium,
              ),
              SizedBox(height: Tokens.spacing.s8),
              Text(
                'O débito automático facilita sua vida como médico, mas se preferir, você pode desativá-lo e reativar a  qualquer momento.',
                style: Tokens.typography.paragraph01Regular.copyWith(
                  color: Tokens.colors.neutral.s500,
                  height: 1.2,
                ),
              ),
              SizedBox(height: Tokens.spacing.s24),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ButtonWidget(
                    text: 'Desativar',
                    onPressed: () => {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              DeactivateAutomaticPaymentPage(vm: vm),
                        ),
                      ),
                    },
                  ),
                  SizedBox(height: Tokens.spacing.s12),
                  ButtonWidget(
                    text: 'Manter débito automático',
                    onPressed: () => context.pop(),
                    isFill: false,
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
