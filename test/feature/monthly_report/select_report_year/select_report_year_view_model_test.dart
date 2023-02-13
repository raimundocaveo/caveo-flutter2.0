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
      // Arrange
      int? tappedMonth;
      const monthNumber = 2;
      sut.onTapMonth = (month) {
        tappedMonth = month.month;
      };

      // Act
      sut.didTapMonth(monthNumber: monthNumber);

      // Assert
      expect(tappedMonth, monthNumber);
    },
  );

  test(
    'Test didTapLastYear when invoked, expect invoke last year',
    () {
      // Arrange
      final expectDate = (DateTime.now().year - 1);

      //Act
      sut.didTapLastYear();

      // Assert
      expect(sut.year, expectDate.toString());
    },
  );

  test(
    'Test didTapNextYear when invoked, expect invoke current year',
    () {
      //Arrange
      final currentYear = DateTime.now().year;

      // Act
      sut.didTapNextYear();

      //Assert
      expect(sut.year, currentYear.toString());
    },
  );
}
