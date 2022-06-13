import 'package:url_launcher/url_launcher.dart';

class LaunchUrl {
  static Future<void> launchInBrowser(String url) async {
    final newUrl = Uri.parse(url);
    if (!await launchUrl(
      newUrl,
      mode: LaunchMode.externalApplication,
    )) {
      throw 'Could not launch $url';
    }
  }
}
