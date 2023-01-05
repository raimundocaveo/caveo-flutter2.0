import 'package:flutter/material.dart';

import '../../../models/transaction.dart';
import '../extract/extract_view.dart';
import 'row_item.dart';

class SliverExtractList extends StatelessWidget {
  final int count;
  final bool hasNotProcessed;
  final List<Transaction> list;
  final ExtractViewModelProtocol viewModel;

  const SliverExtractList({
    super.key,
    required this.list,
    required this.count,
    required this.viewModel,
    required this.hasNotProcessed,
  });

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (_, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: RowItem(
              price: viewModel.price(index, list),
              date: viewModel.formateDate(index, list),
              title: viewModel.description(index, list),
              isExpenses: viewModel.isExpenses(index, list),
              hasNotProcessed: hasNotProcessed,
            ),
          );
        },
        childCount: count,
      ),
    );
  }
}
