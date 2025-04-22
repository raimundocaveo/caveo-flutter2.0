import 'package:dio/dio.dart';
import 'package:result_dart/result_dart.dart';

abstract interface class AsyncResultClient {
  AsyncResult<Response> get(
    String resource, {
    Map<String, String>? headers,
  });
  AsyncResult<Response> post(
    String resource, {
    Map<String, String>? headers,
    Object? body,
  });
  AsyncResult<Response> put(
    String resource, {
    Map<String, String>? headers,
    Object? body,
  });
  AsyncResult<Response> delete(
    String resource, {
    Map<String, String>? headers,
  });
}
