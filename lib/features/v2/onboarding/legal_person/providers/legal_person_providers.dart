import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../review_company_data/view_models/review_company_data_viewmodel.dart';

class LegalPersonProviders {
  List<SingleChildWidget> execute() {
    return [
      ChangeNotifierProvider<ReviewCompanyDataViewModel>(
        create: (_) => ReviewCompanyDataViewModel(),
      ),
    ];
  }
}
