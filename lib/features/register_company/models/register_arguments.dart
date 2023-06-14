import '../../../models/company_data.dart';

class RegisterArguments {
  final CompanyData? companyData;
  final int formPosition;
  RegisterArguments({
    this.companyData,
    required this.formPosition,
  });
}
