import 'package:url_launcher/url_launcher.dart';

typedef Success = void Function();
typedef Failure = void Function();

abstract class LaunchUrlProviderProtocol {
  Future<void> redirectToExternalSite({required String urlPath, Failure? failure, Success? success});
}

class LaunchUrlProvider implements LaunchUrlProviderProtocol {
  @override
  Future<void> redirectToExternalSite({required String urlPath, Failure? failure, Success? success}) async {
    try {
      final url = Uri.parse(urlPath);

      final canLaunch = await launchUrl(url, mode: LaunchMode.externalApplication);

      if (canLaunch) {
        success?.call();
      } else {
        failure?.call();
      }
    } on Exception catch (_) {
      failure?.call();
    }
  }
}
