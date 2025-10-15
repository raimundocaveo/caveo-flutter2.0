import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/button.dart';
import '../../../../design-system/ui/tray/tray_widget.dart';
import '../../../../support/utils/accounting_app_routes.dart';
import '../../../../support/utils/constants.dart';
import '../../../invoice/domain/entities/payer.dart';
import '../../../invoice/ui/viewmodel/invoice_form_viewmodel.dart';

import '../../../invoice/ui/viewmodel/invoice_viewmodel.dart';
import '../../../payer/ui/widgets/payer_edit_options.dart';
import '../../domain/business_payer_entity.dart';
import '../model/business_payer_item.dart';
import '../view_model/business_payer_viewmodel.dart';
import 'business_payer_item.dart';

class BusinessPayerTab extends StatefulWidget {
  const BusinessPayerTab({super.key});

  @override
  State<BusinessPayerTab> createState() => _BusinessPayerTabState();
}

class _BusinessPayerTabState extends State<BusinessPayerTab> {
  late final BusinessPayerViewModel _viewModel;

  late final String? returnTo = (ModalRoute.of(context)?.settings.arguments
      as Map<String, dynamic>?)?['returnTo'];

  @override
  void initState() {
    super.initState();
    _viewModel = context.read<BusinessPayerViewModel>();
    _viewModel.deletePayerCommand.addListener(_listenerDeletePayer);
  }

  void _listenerDeletePayer() {
    if (_viewModel.deletePayerCommand.isSuccess) {
      _viewModel.pagingController.refresh();
    }
  }

  void navigateToErrorScreen() {
    Navigator.of(context).pop();
    Navigator.pushNamed(
      context,
      AccountingAppRoutes.error,
    );
  }

  @override
  void dispose() {
    _viewModel.deletePayerCommand.removeListener(_listenerDeletePayer);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final invoiceFormViewModel = context.watch<InvoiceFormViewModel>();
    if (_viewModel.getBusinessPayerListCommand.isFailure) {
      return const Center(
        child: Text('Erro ao carregar clientes'),
      );
    }

    return RefreshIndicator(
      onRefresh: () async => _viewModel.pagingController.refresh(),
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s20),
            sliver: PagedSliverList<int, BusinessPayerItem>.separated(
              separatorBuilder: (_, __) => Divider(
                height: 1,
                color: Tokens.colors.darkBackground.s50,
              ),
              pagingController: _viewModel.pagingController,
              builderDelegate: PagedChildBuilderDelegate<BusinessPayerItem>(
                animateTransitions: true,
                transitionDuration: const Duration(milliseconds: 600),
                itemBuilder: (_, item, __) => BusinessPayerItemWidget(
                  trayOptions: [
                    PayerEditOptions(
                      payerId: item.id,
                      onEditTap: () {
                        Navigator.popAndPushNamed(
                          context,
                          AccountingAppRoutes.updateBusinessPayer,
                          arguments: item.id,
                        );
                      },
                      onDeleteTap: () {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          elevation: 0,
                          builder: (_) {
                            return TrayWidget(
                              children: [
                                Text(
                                  'Tem certeza que deseja deletar esse cliente?',
                                  style:
                                      Tokens.typography.heading01Bold.copyWith(
                                    color: Tokens.colors.neutralDark.s600,
                                  ),
                                ),
                                SizedBox(
                                  height: Tokens.spacing.s12,
                                ),
                                Text(
                                  'Você está tentando apagar o cliente ${item.name}. Confirma que deseja apagar?',
                                  style: Tokens.typography.paragraph01Regular
                                      .copyWith(
                                    color: Tokens.colors.neutralDark.s500,
                                  ),
                                ),
                                SizedBox(
                                  height: Tokens.spacing.s20,
                                ),
                                AnimatedBuilder(
                                    animation: _viewModel.deletePayerCommand,
                                    builder: (context, snapshot) {
                                      return ButtonWidget(
                                        variant: ButtonVariant.error,
                                        isDisabled: _viewModel
                                            .deletePayerCommand.isRunning,
                                        text: _viewModel
                                                .deletePayerCommand.isRunning
                                            ? 'Deletando...'
                                            : 'Deletar cliente',
                                        isLoading: _viewModel
                                            .deletePayerCommand.isRunning,
                                        onPressed: () async {
                                          try {
                                            await _viewModel.deletePayerCommand
                                                .execute(
                                              item.id,
                                            );
                                            if (!mounted) return;

                                            Navigator.of(context).pop();
                                            Navigator.of(context).pop();
                                          } on ArgumentError {
                                            navigateToErrorScreen();
                                          } on Exception {
                                            navigateToErrorScreen();
                                          }
                                        },
                                      );
                                    }),
                                SizedBox(
                                  height: Tokens.spacing.s12,
                                ),
                                ButtonWidget(
                                  variant: ButtonVariant.secondary,
                                  text: 'Voltar',
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                  },
                                ),
                              ],
                            );
                          },
                        );
                      },
                    )
                  ],
                  onTap: () {
                    invoiceFormViewModel.updatePayer(
                      PayerEntity.createBusinessPayer(
                        businessPayer: BusinessPayerEntity.create(
                          id: item.id,
                          name: item.name,
                          documentNumber: item.documentNumber.formattedValue,
                          email: item.email,
                        ),
                      ),
                    );

                    final formVm = Provider.of<InvoiceFormViewModel>(
                      context,
                      listen: false,
                    );

                    final isCreating = formVm.formMode == FormMode.create;

                    if (isCreating) {
                      _handleCreatingInvoice(
                        Provider.of<InvoiceViewModel>(
                          context,
                          listen: false,
                        ),
                      );

                      return;
                    }

                    Navigator.of(context).pop();
                  },
                  documentNumber: item.documentNumber.formattedValue,
                  enterpriseName: item.name,
                ),
                newPageProgressIndicatorBuilder: (_) =>
                    _buildLoadingIndicator(),
                noItemsFoundIndicatorBuilder: (_) => const _EmptyListWidget(),
                firstPageErrorIndicatorBuilder: (_) => const _EmptyListWidget(),
                firstPageProgressIndicatorBuilder: (_) => _buildSkeletonList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _handleCreatingInvoice(InvoiceViewModel invoiceViewModel) {
    if (invoiceViewModel.canChangeServiceCity) {
      Navigator.pushNamed(
        context,
        AccountingAppRoutes.serviceProvisionCity,
      );

      return;
    }

    Navigator.pushNamed(context, AccountingAppRoutes.invoiceValue);
  }

  Widget _buildLoadingIndicator() {
    return Padding(
      padding: EdgeInsets.only(top: Tokens.spacing.s16),
      child: Center(
        child: Lottie.asset(Constants.lottieLoadingPath),
      ),
    );
  }

  Widget _buildSkeletonList() {
    return Column(
      children: List.generate(
        20,
        (_) => Padding(
          padding: EdgeInsets.only(bottom: Tokens.spacing.s12),
          child: _buildSkeletonItem(),
        ),
      ),
    );
  }

  Widget _buildSkeletonItem() {
    return Skeletonizer(
      child: BusinessPayerItemWidget(
        documentNumber: 'Carregando...',
        enterpriseName: 'Carregando...',
        trayOptions: const [],
        onTap: () {},
      ),
    );
  }
}

class _EmptyListWidget extends StatelessWidget {
  const _EmptyListWidget();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: Tokens.spacing.s16),
      child: Text(
        'Nenhum cliente encontrado',
        style: Tokens.typography.paragraph01Regular.copyWith(
          color: Tokens.colors.neutral.s500,
        ),
      ),
    );
  }
}
