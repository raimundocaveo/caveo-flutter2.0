import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../support/components/default_new_scaffold.dart';
import '../../../support/components/search_text_input.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/svg_viewer.dart';
import '../models/statements.dart';

abstract class StatementsViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  Future<void> reloadData();
  List<Statement> get statements;
  void filterStatements(String query);
  void didTapTax(String transactionKey);
}

class StatementsView extends StatelessWidget {
  final StatementsViewModelProtocol viewModel;

  const StatementsView({super.key, required this.viewModel});

  String _formatDate(DateTime date) {
    return DateFormat(
      'dd MMM',
      'pt_BR',
    ).format(date).toUpperCase().replaceAll('.', '');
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
                builder: (_, _) {
                  if (viewModel.isLoading) return const LoadingPlaceholder();

                  return Consumer<StatementsViewModelProtocol>(
                    builder: (context, viewModel, _) {
                      return Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(22.0),
                            child: SearchTextInput(
                              onChanged: viewModel.filterStatements,
                              hintText: 'Pesquisar transações',
                            ),
                          ),
                          Expanded(
                            child: ListView.builder(
                              padding: const EdgeInsets.only(bottom: 80.0),
                              itemCount: viewModel.statements.length,
                              itemBuilder: (_, index) {
                                final statement = viewModel.statements[index];
                                return Column(
                                  children: [
                                    InkWell(
                                      splashColor: statement.color.withAlpha(
                                        (0.2 * 255).toInt(),
                                      ),
                                      highlightColor: statement.color.withAlpha(
                                        (0.1 * 255).toInt(),
                                      ),
                                      onTap: () => viewModel.didTapTax(
                                        statement.transactionKey,
                                      ),
                                      child: ListTile(
                                        titleAlignment:
                                            ListTileTitleAlignment.center,
                                        leading: Container(
                                          width: 40,
                                          height: 40,
                                          decoration: BoxDecoration(
                                            color: statement.color.withAlpha(
                                              (0.1 * 255).toInt(),
                                            ),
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
                                          statement.type.descriptionPtBr,
                                          style: AppFonts.golosTextMedium(
                                            16,
                                            AppColors.baseGrey,
                                          ),
                                        ),
                                        subtitle: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              statement.beneficiaryOrPayerName,
                                              style: AppFonts.golosTextRegular(
                                                12,
                                                AppColors.baseGrayTitle,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              _formatValue(
                                                statement.transactionAmount
                                                    .toDouble(),
                                              ),
                                              style: AppFonts.golosTextRegular(
                                                12,
                                                AppColors.baseGrey,
                                              ),
                                            ),
                                          ],
                                        ),
                                        trailing: Text(
                                          _formatDate(statement.createdAt),
                                          style: const TextStyle(
                                            color: Colors.grey,
                                          ),
                                        ),
                                        isThreeLine: true,
                                        dense: true,
                                      ),
                                    ),
                                    Divider(
                                      color: AppColors.baseGrey.withAlpha(
                                        (0.1 * 255).toInt(),
                                      ),
                                      thickness: 1,
                                      height: 1,
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                        ],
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
