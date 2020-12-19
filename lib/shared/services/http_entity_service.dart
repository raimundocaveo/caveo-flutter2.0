import 'package:caveo/shared/models/model.dart';
import 'package:caveo/shared/repositories/apiclient.dart';
import 'package:caveo/shared/repositories/query_parameters.dart';
import 'package:caveo/shared/repositories/request.dart';
import 'package:caveo/shared/services/auth_service.dart';
import 'package:flutter/foundation.dart';

abstract class HttpEntityService<T extends Model> extends ChangeNotifier {
  ApiClient client = ApiClient();
  String resource;
  HttpEntityService({@required this.client, @required this.resource});

  T fromJson(Map<String, dynamic> json);

  List<T> state;

  QueryParameters lastUsedParameters;

  dynamic tokens() async {
    final accessToken = "Bearer ${await AuthService.accessToken()}";
    return accessToken;
  }

  Future<List<T>> list({QueryParameters params}) async {
    if (this.state == null ||
        (params != null && !params.equals(lastUsedParameters))) {
      await fetch(params);
    }
    return this.state;
  }

  refresh({QueryParameters params}) async {
    await fetch(params);
  }

  void printWrapped(String text) {
    final pattern = new RegExp('.{1,501}');
    pattern.allMatches(text).forEach((match) => print(match.group(0)));
  }

  Future<Request> prepareRequest(String resource, {Map<String, String> headers, dynamic body}) async {
    dynamic accessToken = await this.tokens();
    Map<String, String> _headers = {"Authorization": accessToken};
    _headers.addAll(headers ?? {});

    return Request(resource: resource, headers: _headers, body: body);
  }

  Future fetch(QueryParameters params) async {
    String requestUrl = this.resource;
    
    if (params != null && params.length() > 0) {
      lastUsedParameters = params;
      print("query parameters:");
      requestUrl += "?${params.formatted()}";
    } else {
      print("no query parameters");
    }

    Request request = await prepareRequest(requestUrl);
    dynamic response = await client.getAll(request);

    List<dynamic> rawList = response['data'];
    this.state = (rawList.map((item) => fromJson(item)).toList());
    
    notifyListeners();
  }

  Future<T> find(String id) async {
    Request request = await prepareRequest(this.resource);
    dynamic response = await client.getById(request, id);
    return fromJson(response.data);
  }

  commitAdd(responseData) {
    T entity = fromJson(responseData);
    state.insert(0, entity);
    notifyListeners();
  }

  commitUpdate(responseData) {
    T entity = fromJson(responseData);
    int index = state.indexWhere((item) => item.id == entity.id);
    state[index] = entity;
    notifyListeners();
  }

  commitDelete(String id) {
    state.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  create(T entity) async {
    Request request = await prepareRequest(this.resource, body: entity.toJson());
    return client.post(request);
  }

  update(T entity) async {
    Request request = await prepareRequest(this.resource, body: entity.toJson());
    return client.put(request, entity.id);
  }

  delete(String id) async {
    Request request = await prepareRequest(this.resource);
    return client.delete(request, id);
  }
}
