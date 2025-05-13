import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import '../../api/routes/onboarding_routes.dart';
import '../../api/routes/profile_routes.dart';
import '../../api/routes/query_tools_routes.dart';
import '../../shared/models/myself_model.dart';
import '../../support/utils/document_picker.dart';
import '../../support/utils/localize.dart';
import '../../support/utils/zip_code_query.dart';
import 'documents_send/document_send_view_controller.dart';
import 'documents_send/document_send_view_model.dart';
import 'finished/finished_view_controller.dart';
import 'finished/finished_view_model.dart';
import 'form/form_view_controller.dart';
import 'form/form_view_model.dart';
import 'models/finished_form_arguments.dart';
import 'models/form_arguments.dart';
import 'onboarding/onboarding_view_controller.dart';
import 'onboarding/onboarding_view_model.dart';
import 'use_cases/get_current_form_use_case.dart';
import 'use_cases/get_new_form_use_case.dart';
import 'use_cases/save_file_use_case.dart';
import 'use_cases/save_form_use_case.dart';
import 'use_cases/sign_document_use_case.dart';

class OnboardingFactory {
  static const String onboardingRoute = '/onboarding/apresentation';
  static const String documentSendRoute = '/document_send';
  static const String finishedRoute = '/finished';
  static const String formRoute = '/onboarding_form';

  static StatefulWidget onboarding() {
    final pageController = PageController();

    final viewModel = OnboardingViewModel(controller: pageController);

    return OnboardingViewController(viewModel: viewModel);
  }

  static StatefulWidget documentSend({required Myself profile}) {
    final l10n = Localize.instance.l10n;
    final routes = OnboardingRoutes();
    final getFormUseCase = GetNewFormUseCase(routes: routes);
    final getCurrentFormUseCase = GetCurrentFormUseCase(routes: routes);

    final viewModel = DocumentSendViewModel(
      l10n: l10n,
      profile: profile,
      getNewFormUseCase: getFormUseCase,
      getCurrentFormUseCase: getCurrentFormUseCase,
    );

    final key = kDebugMode ? UniqueKey() : null;

    return DocumentSendViewController(key: key, viewModel: viewModel);
  }

  static StatefulWidget finished({required FinishedFormArguments arguments}) {
    final viewModel = FinishedViewModel(arguments: arguments);

    final key = kDebugMode ? UniqueKey() : null;

    return FinishedViewController(key: key, viewModel: viewModel);
  }

  static StatefulWidget form({required FormArguments formArguments}) {
    final l10n = Localize.instance.l10n;
    final routes = OnboardingRoutes();
    final profileRoutes = ProfileRoutes();
    final queryToolsRoutes = QueryToolsRoutes();

    final documentPicker = DocumentPicker();
    final saveFormUseCase = SaveFormUseCase(routes: routes);
    final saveFileUseCase = SaveFileUseCase(routes: routes);
    final zipCodeQuery = ZipCodeQuery(routes: queryToolsRoutes);
    final signDocumentUseCase = SignDocumentUseCase(routes: profileRoutes);

    final viewModel = FormViewModel(
      l10n: l10n,
      zipCodeQuery: zipCodeQuery,
      data: formArguments.form,
      documentPicker: documentPicker,
      profile: formArguments.profile,
      saveFileUseCase: saveFileUseCase,
      saveFormUseCase: saveFormUseCase,
      signDocumentUseCase: signDocumentUseCase,
    );

    final key = kDebugMode ? UniqueKey() : null;

    return FormViewController(key: key, viewModel: viewModel);
  }
}
