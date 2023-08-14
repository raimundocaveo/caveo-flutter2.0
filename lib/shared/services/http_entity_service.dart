import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../support/utils/session_manager.dart';
import '../models/model.dart';
import '../repositories/apiclient.dart';
import '../repositories/query_parameters.dart';
import '../repositories/request.dart';

abstract class HttpEntityResponseBase<T extends Model> {
  Response originalReponse;

  HttpEntityResponseBase({required this.originalReponse});

  bool get ok {
    final statusCode = originalReponse.statusCode ?? 0;
    return statusCode >= 200 && statusCode < 300;
  }

  dynamic get rawData {
    return originalReponse.data;
  }
}

class HttpEntityResponse<T extends Model> extends HttpEntityResponseBase {
  T entity;
  @override
  Response originalReponse;

  HttpEntityResponse({required this.originalReponse, required this.entity}) : super(originalReponse: originalReponse);
}

class HttpEntityListResponse<T extends Model> extends HttpEntityResponseBase {
  List<T> entities;

  @override
  Response originalReponse;

  HttpEntityListResponse({required this.originalReponse, required this.entities})
      : super(originalReponse: originalReponse);
}

abstract class HttpEntityService<T extends Model> extends ChangeNotifier {
  QueryParameters? lastUsedParameters;
  var client = ApiClient();
  String resource;

  HttpEntityService({required this.client, required this.resource});

  T fromJson(Map<String, dynamic> json);

  var state = <T>[];

  dynamic tokens() async {
    final token = SessionManager.instance.user?.token;
    final accessToken = 'Bearer $token';
    return accessToken;
  }

  Future<List<T>> list({required QueryParameters params}) async {
    if (state.isEmpty || (!params.equals(lastUsedParameters!))) {
      await fetch(params);
    }
    return state;
  }

  void refresh({QueryParameters? params}) {
    fetch(params!);
  }

  void printWrapped(String text) {
    final pattern = RegExp('.{1,501}');
    pattern.allMatches(text).forEach((match) => print(match.group(0)));
  }

  Future<Request> prepareRequest(
    String resource, {
    QueryParameters? params,
    Map<String, String>? headers,
    dynamic body,
  }) async {
    final accessToken = await tokens();
    if (params != null) {
      if (params.length() > 0) {
        lastUsedParameters = params;
        resource += '?${params.formatted()}';
      }
    }

    final headers = <String, String>{'Authorization': accessToken};
    headers.addAll(headers);

    return Request(resource: resource, headers: headers, body: body);
  }

  Future<List<T>> fetchData({required QueryParameters params}) async {
    final request = await prepareRequest(resource, params: params);
    final response = await client.getAll(request);
    final List rawList = response['data'];

    state = rawList.map((item) => fromJson(item)).toList();

    return rawList.map((item) => fromJson(item)).toList();
  }

  Future<List<T>> fetchLessDataBody({required QueryParameters params}) async {
    final request = await prepareRequest(resource, params: params);
    final response = await client.getAll(request);
    final List rawList = response;

    state = rawList.map((item) => fromJson(item)).toList();

    return rawList.map((item) => fromJson(item)).toList();
  }

  Future fetch(QueryParameters params) async {
    state = await fetchData(params: params);
    if (state.isNotEmpty) {
      notifyListeners();
    }
  }

  Future<T> find(String id) async {
    final request = await prepareRequest(resource);
    final response = await client.getById(request, id);
    return fromJson(response.data);
  }

  void commitAdd(data) {
    T entity = data;
    if ((data is T) == false) entity = fromJson(data);
    state.insert(0, entity);
    notifyListeners();
  }

  void commitUpdate(data) {
    T entity;
    if ((data is T) == false) {
      entity = fromJson(data);
    } else {
      entity = data;
    }

    final index = state.indexWhere((item) => item.id == entity.id);
    state[index] = entity;
    notifyListeners();
  }

  void commitDelete(String id) {
    state.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  Future<HttpEntityResponse> _doCreate(T entity) async {
    final request = await prepareRequest(resource, body: entity.toJson());
    final response = await client.post(request);
    return HttpEntityResponse(originalReponse: response, entity: fromJson(response.data));
  }

  Future<HttpEntityResponse> create(T entity, {bool autoCommit = false}) async {
    final response = await _doCreate(entity);
    if (response.ok && autoCommit) commitAdd(response.entity);
    return response;
  }

  Future<void> update(T entity, {dynamic body}) async {
    final request = await prepareRequest(resource, body: body ?? entity.toJson());
    return client.put(request, entity.id!);
  }

  Future<void> patch(T entity, {dynamic body}) async {
    final request = await prepareRequest(resource, body: body ?? entity.toJson());
    return client.patch(request, entity.id!);
  }

  Future<Response> delete(String id) async {
    final request = await prepareRequest(resource);
    final response = await client.delete(request, id);
    if (response.statusCode == 204) {
      commitDelete(id);
    }
    return response;
  }
}
