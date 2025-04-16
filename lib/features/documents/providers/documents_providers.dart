import 'package:provider/provider.dart';

import '../view_model/document_viewmodel.dart';

class DocumentsProviders {
  List<Provider> execute() {
    return [
      Provider<DocumentViewModel>(create: (context) => DocumentViewModel())
    ];
  }
}
