import '../../../../models/transaction.dart';
import '../../../../shared/utils/date_format_utils.dart';
import '../../../../support/extensions/double_formatter.dart';
import '../../../../support/utils/constants.dart';
import 'sliver_extract_list_view.dart';

class SliverExtractListViewModel extends SliverExtractListViewModelProtocol {
  final List<Transaction> transactions;

  SliverExtractListViewModel({required this.transactions});

  @override
  int get lenghtTransactionList => transactions.length;

  @override
  bool isExpenses(int index) => transactions[index].type == Constants.expenseTaxType;

  @override
  String description(int index) => transactions[index].title;

  @override
  String price(int index) {
    final value = transactions[index].value.toMoney();

    if (transactions[index].type != Constants.expenseTaxType) {
      return '${Constants.plusSignalLabel}$value';
    }
    return value;
  }

  @override
  String formatDate(int index) {
    final dateFormat = transactions[index].date.split('/');

    final day = dateFormat[0];
    final year = dateFormat[2];
    final month = dateFormat[1];

    return DateFormatUtils.dMMMY('$year-$month-$day')?.toUpperCase() ?? '';
  }
}
