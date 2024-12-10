import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/svg_viewer.dart';
import '../models/statements.dart';

abstract class StatementsViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  Future<void> reloadData();
  List<Statement> get statements;
}

class StatementsView extends StatelessWidget {
  final StatementsViewModelProtocol viewModel;

  const StatementsView({super.key, required this.viewModel});

  String _formatDate(DateTime date) {
    return DateFormat('dd MMM', 'pt_BR')
        .format(date)
        .toUpperCase()
        .replaceAll('.', '');
  }

  String _formatValue(double value) {
    final formatter = NumberFormat.currency(
      locale: 'pt_BR',
      symbol: 'R\$',
      decimalDigits: 2,
    );
    return formatter.format(value);
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: viewModel,
      child: DefaultNewScaffold(
        title: 'Extrato',
        body: RefreshIndicator(
          onRefresh: () => viewModel.reloadData(),
          child: LayoutBuilder(
            builder: (_, constraints) {
              return AnimatedBuilder(
                animation: viewModel,
                builder: (_, __) {
                  if (viewModel.isLoading) return const LoadingPlaceholder();

                  return Consumer<StatementsViewModelProtocol>(
                    builder: (context, viewModel, _) {
                      return ListView.builder(
                        padding: const EdgeInsets.only(bottom: 80.0, top: 20.0),
                        itemCount: viewModel.statements.length,
                        itemBuilder: (_, index) {
                          final statement = viewModel.statements[index];
                          return InkWell(
                            splashColor: statement.color.withOpacity(0.2),
                            highlightColor: statement.color.withOpacity(0.1),
                            onTap: () {
                              // Define the action to take when an item is tapped
                              print('Tapped on ${statement.description}');
                              // You can navigate or call a function here
                            },
                            child: ListTile(
                              titleAlignment: ListTileTitleAlignment.center,
                              leading: Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: statement.color.withOpacity(0.1),
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: SvgViewer(
                                    assetPath: statement.icon,
                                    height: 20,
                                    color: statement.color,
                                  ),
                                ),
                              ),
                              title: Text(
                                statement.description,
                                style: AppFonts.golosTextMedium(
                                    16, AppColors.baseGrey),
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(statement.recepient,
                                      style: AppFonts.golosTextRegular(
                                          12, AppColors.baseGrayTitle)),
                                  const SizedBox(height: 4),
                                  Text(
                                    _formatValue(statement.value.toDouble()),
                                    style: AppFonts.golosTextRegular(
                                        12, AppColors.baseGrey),
                                  ),
                                ],
                              ),
                              trailing: Text(
                                _formatDate(statement.createdAt),
                                style: const TextStyle(color: Colors.grey),
                              ),
                              isThreeLine: true,
                              dense: true,
                            ),
                          );
                        },
                      );
                    },
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
