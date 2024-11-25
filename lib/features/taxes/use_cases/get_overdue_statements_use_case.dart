import '../../../api/routes/payment_routes.dart';
import '../../../models/server_error.dart';
import '../../../support/remote_config/remote_config_provider.dart';
import '../../../support/remote_config/remote_config_values.dart';
import '../models/overdue_taxes.dart';

typedef Success = void Function(
  Map<String, dynamic> response,
);
typedef Failure = void Function(ServerError error);

abstract class GetOverdueTaxesUseCaseProtocol {
  void execute({Success? success, Failure? failure});
  TaxesStatus getOverdueTaxStatus(DateTime dateToCompare);
  bool enabled();
  String formatTaxDate(DateTime date);
}

class GetOverdueTaxesUseCase extends GetOverdueTaxesUseCaseProtocol {
  final PaymentRoutesProtocol routes;
  final RemoteConfigProviderProtocol remoteConfig;

  GetOverdueTaxesUseCase({
    required this.routes,
    required this.remoteConfig,
  });

  @override
  void execute({Success? success, Failure? failure}) {
    routes.getOverdueTaxes(
      success: (result) {
        try {
          final overdueTaxes = (result['data'] as List)
              .map((json) => OverdueTaxes.fromMap(json))
              .toList();

          final total = result['total'];

          final response = {
            'total': total,
            'data': overdueTaxes,
          };

          success?.call(response);
        } on Error catch (error) {
          failure?.call(error.asInternalError());
        }
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }

  @override
  bool enabled() {
    return remoteConfig.getBoolean(RemoteConfigValues.alert_overdue_taxes.valueKey);
  }

  @override
  TaxesStatus getOverdueTaxStatus(DateTime dateToCompare) {
    final differenceInDays = DateTime.now().difference(dateToCompare).inDays;

    if(differenceInDays > 0) {
      return TaxesStatus.expired;
    }

    if(differenceInDays >= -6 && differenceInDays <= 0) {
      return TaxesStatus.expiring;
    }

    return TaxesStatus.settled;
  }

  @override
  String formatTaxDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');

    return '$day/$month';
  }
}
