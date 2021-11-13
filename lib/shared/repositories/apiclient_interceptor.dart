import 'package:dio/dio.dart';

class ApiClientInterceptor {
  static bool debugEnabled = true;

  static interceptor() {
    return InterceptorsWrapper(
      onError: (e, errorInterceptorHandler) {
        debugMessage('\n\n\n----------------- ERROR -------------------');
        debugMessage('request:  ${e.requestOptions}');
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
    final pattern = new RegExp('.{1,501}');
    if (debugEnabled) pattern.allMatches(text).forEach((match) => print(match.group(0)));
  }

  static debugMessage(String msg) => debugEnabled ? print(msg) : '';
}
