import 'package:flutter/widgets.dart';

import '../../api/routes/wallet_routes.dart';
import '../../support/utils/download_file.dart';
import 'use_cases/get_documents_use_case.dart';
import 'use_cases/get_link_temporary_use_case.dart';
import 'wallet/wallet_view_controller.dart';
import 'wallet/wallet_view_model.dart';

class WalletFactory {
  static StatefulWidget wallet({required String enterpriseId}) {
    final routes = WalletRoutes();
    final remoteFile = RemoteFile();
    final getTemporaryLinkUseCase = GetTemporaryLinkUseCase(routes: routes);
    final getDocumentUseCase = GetDocumentsUseCase(routes: routes);
    final viewModel = WalletViewModel(
      remoteFile: remoteFile,
      enterpriseId: enterpriseId,
      getDocumentUseCase: getDocumentUseCase,
      getTemporaryLinkUseCase: getTemporaryLinkUseCase,
    );

    return WalletViewController(key: ValueKey(viewModel), viewModel: viewModel);
  }
}
