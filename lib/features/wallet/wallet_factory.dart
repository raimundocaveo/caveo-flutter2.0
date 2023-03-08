import 'package:flutter/widgets.dart';

import '../../api/routes/wallet_routes.dart';
import '../../support/utils/download_file.dart';
import 'send_document/send_document_view_controller.dart';
import 'send_document/send_document_view_model.dart';
import 'use_cases/get_documents_use_case.dart';
import 'use_cases/get_link_temporary_use_case.dart';
import 'wallet/wallet_view_controller.dart';
import 'wallet/wallet_view_model.dart';

class WalletFactory {
  static const String sendDocumentWalletRoute = '/send_document';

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

  static StatefulWidget sendDocument() {
    final routes = WalletRoutes();
    final remoteFile = RemoteFile();
    final viewModel = SendDocumentViewModel();

    return SendDocumentViewController(key: ValueKey(viewModel), viewModel: viewModel);
  }
}
