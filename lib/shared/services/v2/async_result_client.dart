import 'package:result_dart/result_dart.dart';

abstract interface class AsyncResultClient {
  AsyncResult<R> get<R extends Map<String, dynamic>>(
    String resource, {
    Map<String, String>? headers,
  });
  AsyncResult<R> post<R extends Map<String, dynamic>>(
    String resource, {
    Map<String, String>? headers,
    Map<String, dynamic>? body,
  });
  AsyncResult<R> put<R extends Map<String, dynamic>>(
    String resource, {
    Map<String, String>? headers,
    Map<String, dynamic>? body,
  });
  AsyncResult<R> delete<R extends Map<String, dynamic>>(
    String resource, {
    Map<String, String>? headers,
  });
}
