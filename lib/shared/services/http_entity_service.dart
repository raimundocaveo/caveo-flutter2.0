import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../models/model.dart';
import '../repositories/apiclient.dart';
import '../repositories/query_parameters.dart';
import '../repositories/request.dart';
import 'auth_service.dart';

abstract class HttpEntityResponseBase<T extends Model> {
  Response originalReponse;

  HttpEntityResponseBase({@required this.originalReponse});

  bool get ok {
    int statusCode = originalReponse.statusCode ?? 0;
    return statusCode >= 200 && statusCode < 300;
  }

  dynamic get rawData {
    return originalReponse.data;
  }
}

class HttpEntityResponse<T extends Model> extends HttpEntityResponseBase {
  T entity;
  Response originalReponse;

  HttpEntityResponse({@required this.originalReponse, @required this.entity});
}

class HttpEntityListResponse<T extends Model> extends HttpEntityResponseBase {
  List<T> entities;
  Response originalReponse;

  HttpEntityListResponse(
      {@required this.originalReponse, @required this.entities});
}

abstract class HttpEntityService<T extends Model> extends ChangeNotifier {
  ApiClient client = ApiClient();
  String resource;
  HttpEntityService({@required this.client, @required this.resource});

  T fromJson(Map<String, dynamic> json);

  List<T> state = [];

  QueryParameters lastUsedParameters;

  dynamic tokens() async {
    final accessToken = 'Bearer ${await AuthService.accessToken()}';
    return accessToken;
  }

  Future<List<T>> list({QueryParameters params}) async {
    if (state.isEmpty || (params != null && lastUsedParameters != null && !params.equals(lastUsedParameters))) {
      await fetch(params);
    }
    return state;
  }

  refresh({QueryParameters params}) async {
    await fetch(params);
  }

  void printWrapped(String text) {
    final pattern = RegExp('.{1,501}');
    pattern.allMatches(text).forEach((match) => print(match.group(0)));
  }

  Future<Request> prepareRequest(String resource,
      {QueryParameters params,
      Map<String, String> headers,
      dynamic body}) async {
    dynamic accessToken = await tokens();

    if (params != null && params.length() > 0) {
      lastUsedParameters = params;
      resource += '?${params.formatted()}';
    }

    Map<String, String> _headers = {"Authorization": accessToken};
    _headers.addAll(headers ?? {});

    return Request(resource: resource, headers: _headers, body: body);
  }

  Future<List<T>> fetchData({QueryParameters params}) async {
    String requestUrl = resource;
    Request request = await prepareRequest(requestUrl, params: params);
    dynamic response = await client.getAll(request);

    List<dynamic> rawList = response['data'];
    state = (rawList.map((item) => fromJson(item)).toList());



    return (rawList.map((item) => fromJson(item)).toList());
  }

  Future<List<T>> fetchLessDataBody({QueryParameters params}) async {
    String requestUrl = resource;
    Request request = await prepareRequest(requestUrl, params: params);
    dynamic response = await client.getAll(request);
    List<dynamic> rawList = response;


    state = (rawList.map((item) => fromJson(item)).toList());

    return (rawList.map((item) => fromJson(item)).toList());
  }




  Future fetch(QueryParameters params) async {
    state = await fetchData(params: params);
    if (state.isNotEmpty) {
      notifyListeners();
    }
  }

  Future<T> find(String id) async {
    Request request = await prepareRequest(resource);
    dynamic response = await client.getById(request, id);
    return fromJson(response.data);
  }

  commitAdd(data) {
    T entity = data;
    if ((data is T) == false) entity = fromJson(data);
    state.insert(0, entity);
    notifyListeners();
  }

  commitUpdate(data) {
    T entity;
    if ((data is T) == false)
      entity = fromJson(data);
    else
      entity = data;

    int index = state.indexWhere((item) => item.id == entity.id);
    state[index] = entity;
    notifyListeners();
  }

  commitDelete(String id) {
    state.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  Future<HttpEntityResponse> _doCreate(T entity) async {
    Request request =
        await prepareRequest(resource, body: entity.toJson());
    Response response = await client.post(request);
    return HttpEntityResponse(
        originalReponse: response, entity: fromJson(response.data));
  }

  Future<HttpEntityResponse> create(T entity, {bool autoCommit = false}) async {
    HttpEntityResponse response = await _doCreate(entity);
    if (response.ok && autoCommit) commitAdd(response.entity);
    return response;
  }

  update(T entity, {dynamic body}) async {
    Request request =
        await prepareRequest(resource, body: body ?? entity.toJson());
    return client.put(request, entity.id);
  }

  patch(T entity, {dynamic body}) async {
    Request request =
        await prepareRequest(resource, body: body ?? entity.toJson());
    return client.patch(request, entity.id);
  }

  delete(String id) async {
    Request request = await prepareRequest(resource);
    Response response = await client.delete(request, id);
    //print(response.statusCode);
    if (response.statusCode == 204) {
      commitDelete(id);
    }
    return response;
  }
}
