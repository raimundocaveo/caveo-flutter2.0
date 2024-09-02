import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../models/date_range.dart';
import '../../shared/models/servico_model.dart';
import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class ServicesRoutesProtocol {
  void createService({
    required Servico service,
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
  });
  void editService({
    required Servico service,
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
  });
  void deleteService({
    required Servico service,
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
  });
  void getServices({
    DateRange? dateRange,
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
  });
  void getServicesByDateAndId({
    required String clientId,
    required String date,
    Success? success,
    Failure? failure,
  });
  void getRecentService({Success? success, Failure? failure});
  void getAllServiceSeparatedByMonth({Success? success, Failure? failure});
  void getTypeService(
      {Success? success, Failure? failure, VoidCallback? onComplete});
  void getSuggestionDescription({
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
  });
  void deleteSuggestionDescription({
    required String id,
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
  });
  void createSuggestionDescription({
    required String suggestion,
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
  });
  void getSubtypeService({
    required String type,
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
  });
}

class ServicesRoutes extends ServicesRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void createService({
    required Servico service,
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
  }) {
    final endpoint = Endpoint(
      path: '/servico',
      method: Method.post,
      version: 'v3',
      queryParameters: service.toJson(),
    );

    _provider.request(
      endpoint: endpoint,
      success: success,
      failure: failure,
      onComplete: onComplete,
    );
  }

  @override
  void editService({
    required Servico service,
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
  }) {
    final endpoint = Endpoint(
      path: '/servico/${service.id}',
      method: Method.put,
      version: 'v3',
      queryParameters: service.toJson(),
    );

    _provider.request(
      endpoint: endpoint,
      success: success,
      failure: failure,
      onComplete: onComplete,
    );
  }

  @override
  void getServicesByDateAndId({
    required String clientId,
    required String date,
    Success? success,
    Failure? failure,
  }) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v3',
      path: '/servico/por-status?status=PREVISTO&status=NAO_FATURADO',
      queryParameters: {'clientId': clientId, 'date': date},
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getTypeService(
      {Success? success, Failure? failure, VoidCallback? onComplete}) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v3',
      path: '/servico/tipos-servico',
    );

    _provider.request(
      endpoint: endpoint,
      success: success,
      failure: failure,
      onComplete: onComplete,
    );
  }

  @override
  void getServices({
    DateRange? dateRange,
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
  }) {
    final endpoint = Endpoint(
      path: '/servico/filtros',
      method: Method.get,
      version: 'v3',
      queryParameters: dateRange?.asServiceParams(),
    );

    _provider.request(
      endpoint: endpoint,
      success: success,
      failure: failure,
      onComplete: onComplete,
    );
  }

  @override
  void getRecentService({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v3',
      path: '/servico/servicos-recentes',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getAllServiceSeparatedByMonth({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v3',
      path: '/servico/por-mes',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getSuggestionDescription(
      {Success? success, Failure? failure, VoidCallback? onComplete}) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v3',
      path: '/servico/sugestoes',
    );

    _provider.request(
        endpoint: endpoint,
        success: success,
        failure: failure,
        onComplete: onComplete);
  }

  @override
  void deleteSuggestionDescription({
    required String id,
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
  }) {
    final endpoint = Endpoint(
      method: Method.delete,
      version: 'v3',
      path: '/servico/sugestoes/$id',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void createSuggestionDescription({
    required String suggestion,
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
  }) {
    final endpoint = Endpoint(
      method: Method.post,
      version: 'v3',
      path: '/servico/sugestoes',
      data: {'title': suggestion},
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getSubtypeService({
    required String type,
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
  }) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v3',
      path: '/servico/subtipos-servico',
      queryParameters: {'type': type},
    );

    _provider.request(
        endpoint: endpoint,
        success: success,
        failure: failure,
        onComplete: onComplete);
  }

  @override
  void deleteService({
    required Servico service,
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
  }) {
    final endpoint = Endpoint(
        method: Method.delete, version: 'v3', path: '/servico/${service.id}');

    _provider.request(
        endpoint: endpoint,
        success: success,
        failure: failure,
        onComplete: onComplete);
  }
}
