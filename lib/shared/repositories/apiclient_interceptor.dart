import 'package:dio/dio.dart';

class ApiClientInterceptor {
  static bool debugEnabled = true;

  static InterceptorsWrapper interceptor() {
    return InterceptorsWrapper(
      /*
 method: method ?? this.method,
      sendTimeout: sendTimeout ?? this.sendTimeout,
      receiveTimeout: receiveTimeout ?? this.receiveTimeout,
      connectTimeout: connectTimeout ?? this.connectTimeout,
      data: data ?? this.data,
      path: path ?? this.path,
      baseUrl: baseUrl ?? this.baseUrl,
      */
      onError: (e, errorInterceptorHandler) {
        debugMessage('\n\n\n----------------- ERROR -------------------');
        debugMessage('request:  ${e.requestOptions}');
        debugMessage('method:  ${e.requestOptions.method}');
        debugMessage('baseUrl:  ${e.requestOptions.baseUrl}');
        debugMessage('path:  ${e.requestOptions.path}');
        debugMessage('error:  ${e.error}');
        debugMessage('response:  ${e.response}');
        debugMessage('type:  ${e.type}');
        debugMessage('---------------------- END--------------------\n');
        return errorInterceptorHandler.next(e);
      },
      onRequest: (request, handler) {
        debugMessage('\n\n----------------- REQUEST -----------------');
        debugMessage('method: ${request.method}');
        debugMessage('base url: ${request.baseUrl}');
        debugMessage('path: ${request.path}');
        debugMessage('queryParameters: ${request.queryParameters}');
        printWrapped('headers: ${request.headers}');
        debugMessage('body: ${request.data}');
        debugMessage('---------------------- END--------------------\n');
        return handler.next(request);
      },
      onResponse: (response, handler) {
        debugMessage('\n\n\n----------------- RESPONSE -----------------');
        debugMessage('code: ${response.statusCode}');
        debugMessage('body response: ${response.data}');
        debugMessage('---------------------- END--------------------\n');
        return handler.next(response);
      },
    );
  }

  static printWrapped(String text) {
    final pattern = RegExp('.{1,501}');
    if (debugEnabled) pattern.allMatches(text).forEach((match) => print(match.group(0)));
  }

  static void debugMessage(String msg) => debugEnabled ? print(msg) : '';
}
