import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:survicate_sdk/user_trait.dart';

import '../../../../core/domain/entities/user_profile.dart';
import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/button.dart';
import '../../../../design-system/ui/tray/tray_widget.dart';
import '../../../../shared/services/survicate/survicate_service.dart';
import '../../../../support/components/default_new_scaffold.dart';
import '../../../../support/extensions/double_formatter.dart';
import '../../../../support/utils/app_routes.dart';
import '../../../../support/utils/constants.dart';
import '../../../v2/onboarding/view_models/help_button_viewmodel.dart';
import '../../domain/value-object/invoice_status.dart';
import '../model/invoice_list_item.dart';
import '../viewmodel/invoice_form_viewmodel.dart';
import '../viewmodel/invoice_viewmodel.dart';
import 'invoice_container_widget.dart';

class InvoiceScreen extends StatefulWidget {
  const InvoiceScreen({super.key});

  @override
  State<InvoiceScreen> createState() => _InvoiceScreenState();
}

class _InvoiceScreenState extends State<InvoiceScreen> {
  late final InvoiceViewModel viewModel;

  InvoiceListItem? mostRecentInvoice;

  Future<void> _selectMonthYear(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      initialDatePickerMode: DatePickerMode.year,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Tokens.colors.brand.s700,
              onPrimary: Tokens.colors.neutral.s50,
              surface: Tokens.colors.neutral.s50,
              onSurface: Tokens.colors.neutral.s700,
            ),
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
    );

    if (picked != null) {
      setState(() {
        viewModel.selectedDate = picked;
      });

      viewModel.pagingController.refresh();
    }
  }

  @override
  void initState() {
    super.initState();
    
    // Registra a tela no Survicate com nome explícito
    SurvicateService.enterScreen('InvoiceScreen');
    
    viewModel = Provider.of<InvoiceViewModel>(context, listen: false);
    viewModel.getAllowedCitiesCommand.execute(
      timeout: const Duration(seconds: 5),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      viewModel.getMostRecentCommand.execute(
        timeout: const Duration(seconds: 5),
      );
      
      // Identifica o usuário no Survicate
      final userProfile = context.read<UserProfile>();
      SurvicateService.setUserTrait(
        UserTrait.string('userId', userProfile.userId),
      );
    });
  }

  @override
  void dispose() {
    viewModel.getMostRecentCommand.reset();
    super.dispose();
  }

  Future<void> createInvoice() async {
    final viewModel = Provider.of<InvoiceFormViewModel>(context, listen: false);
    viewModel.formMode = FormMode.create;
    viewModel.resetInvoice();
    await Navigator.of(context).pushNamed(AppRoutes.payer);
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<InvoiceViewModel>();
    return DefaultNewScaffold(
      title: 'Notas Fiscais',
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Tokens.colors.neutralLight.s50,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(Tokens.spacing.s16),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.07),
              blurRadius: 15,
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.only(
            bottom: Tokens.spacing.s32,
            left: Tokens.spacing.s20,
            right: Tokens.spacing.s20,
            top: Tokens.spacing.s32,
          ),
          child: ButtonWidget(
            isDisabled: viewModel.getAllowedCitiesCommand.value.isRunning,
            isLoading: viewModel.getAllowedCitiesCommand.value.isRunning,
            onPressed: () async {
              if (viewModel.canEmitInvoice()) {
                unawaited(HapticFeedback.lightImpact());
                await createInvoice();

                return;
              }

              if (!mounted) return;

              await showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                elevation: 0,
                builder: (_) {
                  return TrayWidget(
                    children: [
                      Text(
                        viewModel.certificateTitle,
                        style: Tokens.typography.heading01Bold.copyWith(
                          color: Tokens.colors.neutralDark.s600,
                        ),
                      ),
                      SizedBox(height: Tokens.spacing.s12),
                      Text(
                        viewModel.certificateDescription,
                        style: Tokens.typography.paragraph01Regular.copyWith(
                          color: Tokens.colors.neutralDark.s500,
                        ),
                      ),
                      SizedBox(height: Tokens.spacing.s12),
                      Visibility(
                        visible: viewModel.canSeeCertificateButton,
                        child: ButtonWidget(
                          text: 'Fazer um novo certificado',
                          onPressed: () {
                            unawaited(HapticFeedback.lightImpact());
                            Navigator.of(context).pop();
                            context
                                .read<HelpButtonViewModel>()
                                .helpCommand
                                .execute();
                          },
                        ),
                      ),
                      SizedBox(height: Tokens.spacing.s20),
                      ButtonWidget(
                        variant: ButtonVariant.secondary,
                        text:
                            viewModel.getInvoiceStatus() ==
                                CertificateStatus.expiringSoon
                            ? 'Continuar mesmo assim'
                            : 'Voltar',
                        onPressed: () {
                          Navigator.of(context).pop();
                          if (viewModel.getInvoiceStatus() ==
                              CertificateStatus.expiringSoon) {
                            createInvoice();
                            return;
                          }
                        },
                      ),
                    ],
                  );
                },
              );
            },
            text: 'Emitir nota fiscal',
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.only(top: Tokens.spacing.s20),
        child: RefreshIndicator(
          onRefresh: () async {
            viewModel.pagingController.refresh();
            await viewModel.getMostRecentCommand.execute();
          },
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s20),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    Text(
                      'Última nota fiscal emitida',
                      style: Tokens.typography.heading02Medium.copyWith(
                        color: Tokens.colors.neutralDark.s600,
                      ),
                    ),
                    SizedBox(height: Tokens.spacing.s12),
                    AnimatedBuilder(
                      animation: viewModel.getMostRecentCommand,
                      builder: (_, _) {
                        if (viewModel.getMostRecentCommand.value.isRunning) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildSkeletonItem(1),
                              SizedBox(height: Tokens.spacing.s32),
                            ],
                          );
                        }

                        final invoice = viewModel.mostRecentInvoice;
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (invoice != null)
                              InvoiceContainerWidget(
                                expectedDate: viewModel.handleExpectedDate(
                                  invoice,
                                ),
                                enterpriseName: invoice.businessPayer.name,
                                amount: invoice.total.toMoney(),
                                status: invoice.status,
                                id: invoice.id,
                                onTap: () {
                                  Navigator.pushNamed(
                                    context,
                                    AppRoutes.invoiceDetail,
                                    arguments: {'id': invoice.id},
                                  );
                                },
                              )
                            else
                              Text(
                                'Nenhuma nota fiscal encontrada',
                                style: Tokens.typography.paragraph01Regular
                                    .copyWith(
                                      color: Tokens.colors.neutral.s500,
                                    ),
                              ),
                            SizedBox(height: Tokens.spacing.s32),
                          ],
                        );
                      },
                    ),
                  ]),
                ),
              ),
              SliverPadding(
                padding: EdgeInsets.all(Tokens.spacing.s20),
                sliver: SliverToBoxAdapter(
                  child: Flex(
                    direction: Axis.horizontal,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Histórico de Notas',
                        style: Tokens.typography.heading02Medium.copyWith(
                          color: Tokens.colors.neutralDark.s600,
                        ),
                      ),
                      TextButton(
                        onPressed: () => _selectMonthYear(context),
                        style: TextButton.styleFrom(
                          backgroundColor: Tokens.colors.lightBackground.s500,
                          foregroundColor: Tokens.colors.neutralDark.s600,
                          textStyle: Tokens.typography.paragraph01Regular,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              viewModel.formatedSelectedDate(),
                              style: Tokens.typography.paragraph02Medium
                                  .copyWith(
                                    color: Tokens.colors.neutralDark.s500,
                                  ),
                            ),
                            SizedBox(width: Tokens.spacing.s4),
                            Icon(
                              Icons.calendar_month_outlined,
                              size: Tokens.spacing.s20,
                              color: Tokens.colors.neutralDark.s500,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s20),
                sliver: PagingListener<int, InvoiceListItem>(
                  controller: viewModel.pagingController,
                  builder: (context, state, fetchNextPage) =>
                      PagedSliverList<int, InvoiceListItem>.separated(
                        separatorBuilder: (_, _) =>
                            SizedBox(height: Tokens.spacing.s12),
                        state: state,
                        fetchNextPage: fetchNextPage,
                        builderDelegate:
                            PagedChildBuilderDelegate<InvoiceListItem>(
                              animateTransitions: true,
                              transitionDuration: const Duration(
                                milliseconds: 600,
                              ),
                              itemBuilder: (_, invoice, _) =>
                                  InvoiceContainerWidget(
                                    amount: invoice.total.toMoney(),
                                    expectedDate: viewModel.handleExpectedDate(
                                      invoice,
                                    ),
                                    enterpriseName: invoice.businessPayer.name,
                                    status: invoice.status,
                                    id: invoice.id,
                                    onTap: () {
                                      Navigator.pushNamed(
                                        context,
                                        AppRoutes.invoiceDetail,
                                        arguments: {'id': invoice.id},
                                      );
                                    },
                                  ),
                              newPageProgressIndicatorBuilder: (_) =>
                                  _buildLoadingIndicator(),
                              noItemsFoundIndicatorBuilder: (_) =>
                                  const _EmptyListWidget(),
                              firstPageErrorIndicatorBuilder: (_) =>
                                  const _EmptyListWidget(),
                              firstPageProgressIndicatorBuilder: (_) =>
                                  _buildSkeletonList(),
                            ),
                      ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSkeletonItem(int index) {
    return Skeletonizer(
      child: InvoiceContainerWidget(
        expectedDate: 'Carregando...',
        enterpriseName: 'Carregando...',
        amount: 0.0.toMoney(),
        status: InvoiceStatusValueObject.emitting(),
        id: index.toString(),
        onTap: () {},
      ),
    );
  }

  Widget _buildSkeletonList() {
    return Column(
      children: List.generate(
        20,
        (index) => Padding(
          padding: EdgeInsets.only(bottom: Tokens.spacing.s12),
          child: _buildSkeletonItem(index),
        ),
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return Padding(
      padding: EdgeInsets.only(top: Tokens.spacing.s16),
      child: Center(child: Lottie.asset(Constants.lottieLoadingPath)),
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
        'Nenhuma nota fiscal encontrada',
        style: Tokens.typography.paragraph01Regular.copyWith(
          color: Tokens.colors.neutral.s500,
        ),
      ),
    );
  }
}
