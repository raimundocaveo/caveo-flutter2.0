import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class OnboardingRoutesProtocol {
  void getNewForm({Success? success, Failure? failure});
  void getCurrentForm({Success? success, Failure? failure});
  void saveForm({required String form, required String idempotencyKey, Success? success, Failure? failure});
  void saveFile({required String base64, required String nameFile, Success? success, Failure? failure});
}

class OnboardingRoutes extends OnboardingRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getNewForm({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v3',
      path: '/coleta-de-documentos/formulario',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void saveForm({required String form, required String idempotencyKey, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.post,
      version: 'v3',
      path: '/coleta-de-documentos/salvar-formulario',
      data: {'form': form},
    );

    _provider.request(endpoint: endpoint, headers: {'x-idempotency-key': idempotencyKey}, success: success, failure: failure);
  }

  @override
  void getCurrentForm({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v3',
      path: '/coleta-de-documentos',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void saveFile({required String base64, required String nameFile, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.post,
      version: 'v3',
      path: '/coleta-de-documentos/salvar-arquivos',
      data: {
        'base64': base64,
        'name': nameFile,
      },
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
