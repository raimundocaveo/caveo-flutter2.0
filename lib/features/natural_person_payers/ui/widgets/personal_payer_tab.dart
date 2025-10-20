import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../design-system/tokens.dart';
import '../../../../support/utils/accounting_app_routes.dart';
import '../../../../support/utils/constants.dart';
import '../../../business_payers/ui/widgets/edit/delete_payer_widget.dart';
import '../../../invoice/domain/entities/payer.dart';
import '../../../invoice/ui/viewmodel/invoice_form_viewmodel.dart';
import '../../../invoice/ui/viewmodel/invoice_viewmodel.dart';
import '../../../payer/ui/widgets/payer_edit_options.dart';
import '../../domain/natural_person_payer_entity.dart';
import '../model/natural_person_payer_item.dart';
import '../view_model/natural_person_payer_viewmodel.dart';
import 'natural_person_payer_item.dart';

class NaturalPersonPayerTab extends StatefulWidget {
  const NaturalPersonPayerTab({super.key});

  @override
  State<NaturalPersonPayerTab> createState() => _NaturalPersonPayerTabState();
}

class _NaturalPersonPayerTabState extends State<NaturalPersonPayerTab> {
  late final PersonalPayerViewModel _viewModel;

  late final String? returnTo = (ModalRoute.of(context)?.settings.arguments
      as Map<String, dynamic>?)?['returnTo'];

  @override
  void initState() {
    super.initState();
    _viewModel = context.read<PersonalPayerViewModel>();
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

  @override
  Widget build(BuildContext context) {
    final invoiceViewModel = context.watch<InvoiceFormViewModel>();
    if (_viewModel.getPersonalPayerListCommand.isFailure) {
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
            sliver: PagedSliverList<int, NaturalPersonPayerItem>.separated(
              separatorBuilder: (_, __) => Divider(
                height: 1,
                color: Tokens.colors.darkBackground.s50,
              ),
              pagingController: _viewModel.pagingController,
              builderDelegate:
                  PagedChildBuilderDelegate<NaturalPersonPayerItem>(
                animateTransitions: true,
                transitionDuration: const Duration(milliseconds: 600),
                itemBuilder: (_, item, __) => NaturalPersonPayerItemWidget(
                  trayOptions: [
                    PayerEditOptions(
                      payerId: item.id,
                      onEditTap: () {
                        Navigator.popAndPushNamed(
                          context,
                          AccountingAppRoutes.naturalPersonPayerEdit,
                          arguments: item.id,
                        );
                      },
                      onDeleteTap: () {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          elevation: 0,
                          builder: (_) {
                            return DeletePayerWidget(
                              payerId: item.id,
                              payerName: item.name,
                              onDeleteSuccess: () {
                                _viewModel.pagingController.refresh();
                              },
                            );
                          },
                        );
                      },
                    ),
                  ],
                  onTap: () {
                    invoiceViewModel.updatePayer(
                      PayerEntity.createNaturalPersonPayer(
                        naturalPerson: NaturalPersonPayerEntity.create(
                          id: item.id,
                          name: item.name,
                          documentNumber: item.documentNumber.formattedValue,
                          email: item.email,
                        ),
                      ),
                    );

                    final isCreating =
                        invoiceViewModel.formMode == FormMode.create;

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
      child: NaturalPersonPayerItemWidget(
        trayOptions: const [],
        documentNumber: 'Carregando...',
        enterpriseName: 'Carregando...',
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
