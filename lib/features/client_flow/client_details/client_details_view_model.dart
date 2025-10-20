
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../localization/localization.dart';
import '../../../models/client.dart';
import '../components/client_info/client_info_view.dart';
import '../components/client_info/client_info_view_model.dart';
import '../use_cases/delete_client_use_case.dart';
import 'client_details_view_controller.dart';

class ClientDetailsViewModel extends ClientDetailsProtocol {
  final Localization l10n;
  final DeleteClientUseCaseProtocol deleteClienteUseCase;

  ClientDetailsViewModel({
    required this.client,
    required this.deleteClienteUseCase,
    required this.l10n,
  });

  @override
  final Client client;

  @override
  ClientInfoViewModelProtocol get clientInfoViewModel => ClientInfoViewModel(client: client, l10n: l10n);

  @override
  void didTapDeleteClient() {
    onTapDeleteClient?.call();
  }

  @override
  void didTapEditClient() {
    onTapEditClient?.call(client);
  }

  @override
  void didTapDeleteCliente() {
    final id = client.id;

    deleteClienteUseCase.execute(
      id: id ?? -1,
      success: (_) {
        onSuccessDelete?.call();
      },
      failure: (error) async {
        await Sentry.captureException(error);

        onFailureDeleteClient?.call(error.description);
      },
    );
  }

  @override
  void didTapPreviousStep() {
    onTapPreviousStep?.call();
  }
}
