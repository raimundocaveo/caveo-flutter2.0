import 'package:flutter/widgets.dart';

import '../../api/routes/wallet_routes.dart';
import '../../support/utils/constants.dart';
import '../../support/utils/document_picker.dart';
import '../../support/utils/download_file.dart';
import '../../support/utils/localize.dart';
import 'models/document_arguments.dart';
import 'models/wallet_directory_arguments.dart';
import 'send_document/send_document_view_controller.dart';
import 'send_document/send_document_view_model.dart';
import 'use_cases/delete_document_use_case.dart';
import 'use_cases/get_documents_use_case.dart';
import 'use_cases/get_link_temporary_use_case.dart';
import 'use_cases/save_document_use_case.dart';
import 'wallet/wallet_view_controller.dart';
import 'wallet/wallet_view_model.dart';
import 'wallet_directory/wallet_directory_view_controller.dart';
import 'wallet_directory/wallet_directory_view_model.dart';

class WalletFactory {
  static const String sendDocumentWalletRoute = '/send_document';
  static const String walletDirectoryRoute = '/wallet_directory';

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

    return WalletViewController(key: Constants.debugUniqueKey, viewModel: viewModel);
  }

  static StatefulWidget walletDirectory({required WalletDirectoryArguments arguments}) {
    final routes = WalletRoutes();
    final remoteFile = RemoteFile();
    final deleteDocumentUseCase = DeleteDocumentUseCase(routes: routes);
    final getTemporaryLinkUseCase = GetTemporaryLinkUseCase(routes: routes);

    final viewModel = WalletDirectoryViewModel(
      remoteFile: remoteFile,
      arguments: arguments,
      deleteDocumentUseCase: deleteDocumentUseCase,
      getTemporaryLinkUseCase: getTemporaryLinkUseCase,
    );

    return WalletDirectoryViewController(key: Constants.debugUniqueKey, viewModel: viewModel);
  }

  static StatefulWidget sendDocument({required DocumentArguments arguments}) {
    final routes = WalletRoutes();
    final l10n = Localize.instance.l10n;
    final documentPicker = DocumentPicker();
    final saveDocumenUseCase = SaveDocumentUseCase(routes: routes);
    final viewModel = SendDocumentViewModel(
      l10n: l10n,
      documentPicker: documentPicker,
      enterpriseId: arguments.enterpriseId,
      saveDocumentUseCase: saveDocumenUseCase,
      hasEnablePayslip: arguments.hasEnablePayslip,
      limitSizeDocument: arguments.limitSizeDocument,
    );

    return SendDocumentViewController(key: Constants.debugUniqueKey, viewModel: viewModel);
  }
}
