import 'package:caveo/features/monthly_report/select_report_year/select_report_year_view_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late SelectReportYearViewModel sut;

  setUp(() {
    sut = SelectReportYearViewModel();
  });

  test(
    'Test didTapMonth when invoked, expect invoke onTapMonth',
    () {
      var invokedOnTapMonth = 0;
      sut.onTapMonth = (_) {
        invokedOnTapMonth++;
      };
      sut.didTapMonth(2);

      expect(invokedOnTapMonth, 1);
    },
  );

  test(
    'Test didTapLastYear when invoked, expect invoke last year',
    () {
      final expectDate = (DateTime.now().year - 1).toString();
      sut.didTapLastYear();

      expect(sut.year, expectDate);
    },
  );

  test(
    'Test didTapNextYear when invoked, expect invoke current year',
    () {
      sut.didTapNextYear();

      expect(sut.year, DateTime.now().year.toString());
    },
  );
}
