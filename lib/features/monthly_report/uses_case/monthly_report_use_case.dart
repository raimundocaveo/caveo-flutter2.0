import '../../../api/routes/report_routes.dart';
import '../../../models/server_error.dart';
import '../models/monthly_report.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(MonthlyReport report);

abstract class MonthlyReportUseCaseProtocol {
  void execute({required String month, required String year, Success? success, Failure? failure});
}

class MonthlyReportUseCase extends MonthlyReportUseCaseProtocol {
  ReportRoutesProtocol routes;

  MonthlyReportUseCase({required this.routes});

  @override
  void execute({required String month, required String year, Success? success, Failure? failure}) {
    routes.getMonthlyReport(
      year: year,
      month: month,
      success: (result) {
        try {
          final report = MonthlyReport.fromMap(result);
          success?.call(report);
        } on Error catch (error) {
          failure?.call(error.asInternalError());
        }
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }
}
