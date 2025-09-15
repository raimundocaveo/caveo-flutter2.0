import '../../../../core/domain/value_object/money_value_object.dart';
import '../../model/net_income_api_model.dart';
import '../repository/net_income_simulator.dart';

extension NetIcomeApiModelMapper on NetIncomeApiModel {
  NetIncomeRepositoryOutputDTO toRepositoryDTO() {
    return NetIncomeRepositoryOutputDTO(
      netIncome: MoneyValueObject.create(netIncome),
      das: MoneyValueObject.create(das),
      inss: MoneyValueObject.create(inss),
      irrf: MoneyValueObject.create(irrf),
      prolabore: MoneyValueObject.create(prolabore),
      taxPercentage: MoneyValueObject.create(taxPercentage),
      totalTaxes: MoneyValueObject.create(totalTaxes),
      value: MoneyValueObject.create(value),
    );
  }
}
