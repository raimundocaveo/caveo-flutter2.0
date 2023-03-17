import 'package:flutter/widgets.dart';

import '../../api/routes/wallet_routes.dart';
import '../../support/utils/document_picker.dart';
import '../../support/utils/download_file.dart';
import '../../support/utils/localize.dart';
import 'send_document/send_document_view_controller.dart';
import 'send_document/send_document_view_model.dart';
import 'use_cases/delete_document_use_case.dart';
import 'use_cases/get_documents_use_case.dart';
import 'use_cases/get_link_temporary_use_case.dart';
import 'use_cases/save_document_use_case.dart';
import 'wallet/wallet_view_controller.dart';
import 'wallet/wallet_view_model.dart';

class WalletFactory {
  static const String sendDocumentWalletRoute = '/send_document';

  static StatefulWidget wallet({required String enterpriseId}) {
    final routes = WalletRoutes();
    final remoteFile = RemoteFile();
    final deleteDocumentUseCase = DeleteDocumentUseCase(routes: routes);
    final getTemporaryLinkUseCase = GetTemporaryLinkUseCase(routes: routes);
    final getDocumentUseCase = GetDocumentsUseCase(routes: routes);
    final viewModel = WalletViewModel(
      remoteFile: remoteFile,
      enterpriseId: enterpriseId,
      getDocumentUseCase: getDocumentUseCase,
      deleteDocumentUseCase: deleteDocumentUseCase,
      getTemporaryLinkUseCase: getTemporaryLinkUseCase,
    );

    return WalletViewController(key: ValueKey(viewModel), viewModel: viewModel);
  }

  static StatefulWidget sendDocument({required String enterpriseId}) {
    final routes = WalletRoutes();
    final l10n = Localize.instance.l10n;
    final documentPicker = DocumentPicker();
    final saveDocumenUseCase = SaveDocumentUseCase(routes: routes);
    final viewModel = SendDocumentViewModel(
      l10n: l10n,
      enterpriseId: enterpriseId,
      documentPicker: documentPicker,
      saveDocumentUseCase: saveDocumenUseCase,
    );

    return SendDocumentViewController(key: ValueKey(viewModel), viewModel: viewModel);
  }
}
