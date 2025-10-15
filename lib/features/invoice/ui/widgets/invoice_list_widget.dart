import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../design-system/tokens.dart';
import '../../../../support/extensions/double_formatter.dart';
import '../../../../support/utils/accounting_app_routes.dart';
import '../../domain/value-object/invoice_status.dart';
import '../model/invoice_list_item.dart';
import '../viewmodel/invoice_viewmodel.dart';
import 'invoice_container_widget.dart';

class InvoiceListWidget extends StatelessWidget {
  const InvoiceListWidget({super.key, required this.viewModel});

  final InvoiceViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<PagingState<int, InvoiceListItem>>(
      valueListenable: viewModel.pagingController,
      builder: (_, state, __) {
        final isLoading = state.status == PagingStatus.loadingFirstPage;
        if (isLoading) {
          return _buildSkeletonList();
        }
        return PagedListView<int, InvoiceListItem>.separated(
          separatorBuilder: (_, __) => SizedBox(height: Tokens.spacing.s12),
          pagingController: viewModel.pagingController,
          builderDelegate: PagedChildBuilderDelegate<InvoiceListItem>(
            animateTransitions: true,
            transitionDuration: const Duration(milliseconds: 600),
            itemBuilder: (_, item, __) => InvoiceContainerWidget(
              expectedDate: item.expectedDate,
              enterpriseName: item.businessPayer.name,
              amount: item.total?.toMoney() ?? 'N/A',
              status: item.status,
              id: item.id,
              onTap: () {
                Navigator.pushNamed(
                  context,
                  AccountingAppRoutes.invoiceDetail,
                  arguments: {
                    'id': item.id,
                  },
                );
              },
            ),
            firstPageErrorIndicatorBuilder: (_) => const _EmptyListWidget(),
            noItemsFoundIndicatorBuilder: (_) => const _EmptyListWidget(),
          ),
        );
      },
    );
  }

  Widget _buildSkeletonList() {
    return ListView.separated(
      itemCount: 5,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (_, __) => SizedBox(height: Tokens.spacing.s12),
      itemBuilder: (_, index) => Skeletonizer(
        child: InvoiceContainerWidget(
          id: index.toString(),
          expectedDate: 'Carregando...',
          enterpriseName: 'Carregando...',
          amount: 0.0.toMoney(),
          status: InvoiceStatusValueObject.emitting(),
          onTap: () {},
        ),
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
        'Nenhuma nota fiscal encontrada',
        style: Tokens.typography.paragraph01Regular.copyWith(
          color: Tokens.colors.neutral.s500,
        ),
      ),
    );
  }
}
