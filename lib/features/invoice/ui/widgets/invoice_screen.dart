import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:lottie/lottie.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../core/domain/entities/user_profile.dart';
import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/button.dart';
import '../../../../support/components/default_new_scaffold.dart';
import '../../../../support/extensions/date_time_formatter.dart';
import '../../../../support/extensions/double_formatter.dart';
import '../../../../support/utils/app_routes.dart';
import '../../../../support/utils/constants.dart';
import '../../domain/entities/invoice.dart';
import '../../domain/value-object/invoice_status.dart';
import '../model/invoice_list_item.dart';
import '../viewmodel/invoice_viewmodel.dart';
import 'invoice_container_widget.dart';

class InvoiceScreen extends StatefulWidget {
  const InvoiceScreen({super.key});

  @override
  State<InvoiceScreen> createState() => _InvoiceScreenState();
}

class _InvoiceScreenState extends State<InvoiceScreen> {
  late final InvoiceViewModel _viewModel;

  DateTime? selectedDate;

  Future<void> _selectMonthYear(BuildContext context) async {
    final picked = await showMonthPicker(
      headerColor: Tokens.colors.brand.s700,
      backgroundColor: Tokens.colors.neutral.s50,
      currentMonthTextColor: Tokens.colors.brand.s900,
      unselectedMonthTextColor: Tokens.colors.neutral.s700,
      selectedMonthTextColor: Tokens.colors.neutral.s50,
      selectedMonthBackgroundColor: Tokens.colors.brand.s700,
      cancelWidget: Text(
        'Cancelar',
        style: Tokens.typography.paragraph01Regular.copyWith(
          color: Tokens.colors.neutral.s500,
        ),
      ),
      confirmWidget: Text(
        'Confirmar',
        style: Tokens.typography.paragraph01Regular.copyWith(
          color: Tokens.colors.brand.s700,
        ),
      ),
      context: context,
      initialDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _viewModel = Provider.of<InvoiceViewModel>(context, listen: false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _viewModel.getMostRecentCommand
          .execute(timeout: const Duration(seconds: 20));
      _viewModel.pagingController.refresh();
    });
  }

  @override
  void dispose() {
    _viewModel.getMostRecentCommand.reset();
    super.dispose();
  }

  Future<void> createInvoice() async {
    _viewModel.resetInvoice();
    await Navigator.of(context).pushNamed(AppRoutes.businessPayer);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      title: 'Notas Fiscais',
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(
          bottom: Tokens.spacing.s32,
          left: Tokens.spacing.s20,
          right: Tokens.spacing.s20,
          top: Tokens.spacing.s32,
        ),
        child: ButtonWidget(
          onPressed: () async {
            await createInvoice();
          },
          text: 'Emitir nota fiscal',
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          _viewModel.pagingController.refresh();
          await _viewModel.getMostRecentCommand.execute();
        },
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s20),
              sliver: SliverList(
                delegate: SliverChildListDelegate([..._buildHeader()]),
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s20),
              sliver: PagedSliverList<int, InvoiceListItem>.separated(
                separatorBuilder: (_, __) =>
                    SizedBox(height: Tokens.spacing.s12),
                pagingController: _viewModel.pagingController,
                builderDelegate: PagedChildBuilderDelegate<InvoiceListItem>(
                  animateTransitions: true,
                  transitionDuration: const Duration(milliseconds: 600),
                  itemBuilder: (_, item, __) => InvoiceContainerWidget(
                      amount: item.total.toMoney(),
                      expectedDate: item.expectedDate,
                      enterpriseName: item.businessPayer.name,
                      status: item.status,
                      id: item.id,
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          AppRoutes.invoiceDetail,
                          arguments: {
                            'id': item.id,
                          },
                        );
                      }),
                  newPageProgressIndicatorBuilder: (_) =>
                      _buildLoadingIndicator(),
                  noItemsFoundIndicatorBuilder: (_) => const _EmptyListWidget(),
                  firstPageErrorIndicatorBuilder: (_) =>
                      const _EmptyListWidget(),
                  firstPageProgressIndicatorBuilder: (_) =>
                      _buildSkeletonList(),
                ),
              ),
            ),
          ],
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
      child: Center(
        child: Lottie.asset(Constants.lottieLoadingPath),
      ),
    );
  }

  List<Widget> _buildHeader() {
    return [
      AnimatedBuilder(
        animation: _viewModel.getMostRecentCommand,
        builder: (_, __) {
          if (_viewModel.getMostRecentCommand.isRunning) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSkeletonItem(1),
                SizedBox(height: Tokens.spacing.s32),
              ],
            );
          }

          final invoice = _viewModel.mostRecentInvoice;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Nota Fiscal mais recente',
                style: Tokens.typography.paragraph01Medium
                    .copyWith(color: Tokens.colors.neutral.s500),
              ),
              SizedBox(height: Tokens.spacing.s12),
              if (invoice != null)
                InvoiceContainerWidget(
                  expectedDate: invoice.expectedDate,
                  enterpriseName: invoice.businessPayer.name,
                  amount: invoice.total.toMoney(),
                  status: invoice.status,
                  id: invoice.id,
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.invoiceDetail,
                      arguments: {
                        'id': invoice.id,
                      },
                    );
                  },
                )
              else
                Text(
                  'Nenhuma nota fiscal encontrada',
                  style: Tokens.typography.paragraph01Regular.copyWith(
                    color: Tokens.colors.neutral.s500,
                  ),
                ),
              SizedBox(height: Tokens.spacing.s32),
              Flex(
                direction: Axis.horizontal,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Histórico de Notas Fiscais',
                    style: Tokens.typography.paragraph01Medium
                        .copyWith(color: Tokens.colors.neutral.s500),
                  ),
                  TextButton(
                    onPressed: () => _selectMonthYear(context),
                    style: TextButton.styleFrom(
                      foregroundColor: Tokens.colors.brand.s700,
                      textStyle: Tokens.typography.paragraph01Regular,
                    ),
                    child: Text(handleFilter()),
                  )
                ],
              ),
              SizedBox(height: Tokens.spacing.s12),
            ],
          );
        },
      ),
    ];
  }

  String handleFilter() {
    if (selectedDate == null) {
      return 'Selecionar mês/ano';
    }

    final month = selectedDate!.monthName();
    final formattedMonth =
        month[0].toUpperCase() + month.substring(1).toLowerCase();

    return '$formattedMonth/${selectedDate!.year}';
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
