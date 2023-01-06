import 'package:flutter/material.dart';

import '../row_item.dart';

abstract class SliverExtractListViewModelProtocol {
  int get lenghtTransactionList;
  String price(int index);
  bool isExpenses(int index);
  String description(int index);
  String formatDate(int index);
}

class SliverExtractList<ViewModel extends SliverExtractListViewModelProtocol> extends StatelessWidget {
  final bool isProcessingStatus;
  final ViewModel viewModel;

  const SliverExtractList({
    super.key,
    required this.viewModel,
    required this.isProcessingStatus,
  });

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (_, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: RowItem(
              price: viewModel.price(index),
              date: viewModel.formatDate(index),
              title: viewModel.description(index),
              isExpenses: viewModel.isExpenses(index),
              hasNotProcessed: isProcessingStatus,
            ),
          );
        },
        childCount: viewModel.lenghtTransactionList,
      ),
    );
  }
}
