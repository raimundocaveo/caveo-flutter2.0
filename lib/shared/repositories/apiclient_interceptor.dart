import 'package:dio/dio.dart';

class ApiClientInterceptor {
  static bool debugEnabled = true;
  static interceptor() {
    return InterceptorsWrapper(
      onError: (e) {
        debugMessage('\n\n\n----------------- ERROR -------------------');
        debugMessage('request:  ${e.request}');
        debugMessage('error:  ${e.error}');
        debugMessage('response:  ${e.response}');
        debugMessage('type:  ${e.type}');
        debugMessage('---------------------- END--------------------\n');
      },
      onRequest: (options) {
        debugMessage('\n\n----------------- REQUEST -----------------');
        debugMessage('method: ${options.method}');
        debugMessage('base url: ${options.baseUrl}');
        debugMessage('path: ${options.path}');
        debugMessage('queryParameters: ${options.queryParameters}');
        printWrapped('headers: ${options.headers}');
        debugMessage('body: ${options.data}');
        debugMessage('---------------------- END--------------------\n');
      },
      onResponse: (res) {
        debugMessage('\n\n\n----------------- RESPONSE -----------------');
        debugMessage('code: ${res.statusCode}');
        debugMessage('body response: ${res.data}');
        debugMessage('---------------------- END--------------------\n');
      },
    );
  }

  static printWrapped(String text) {
    final pattern = new RegExp('.{1,501}');
    if (debugEnabled)
      pattern.allMatches(text).forEach((match) => print(match.group(0)));
  }

  static debugMessage(String msg) => debugEnabled ? print(msg) : '';
}
