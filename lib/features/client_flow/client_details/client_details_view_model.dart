import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../shared/models/cliente_model.dart';
import '../../../support/utils/constants.dart';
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
  final Cliente client;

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
    final id = int.parse(client.id ?? '');

    deleteClienteUseCase.execute(
      id: id,
      success: (clients) {
        onSuccessDelete?.call();
      },
      failure: (error) {
        onFailureDeleteClient?.call(error.description);
      },
    );
  }

  @override
  void onSelectedPopupMenu(int value) {
    if (value == Constants.firstItem) {
      didTapEditClient();
    } else {
      didTapDeleteClient();
    }
  }

  @override
  void didTapPreviousStep() {
    onTapPreviousStep?.call();
  }
}
