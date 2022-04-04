import 'package:url_launcher/url_launcher.dart';

class LaunchUrl {
  static Future<void> launchInBrowser(String url) async {
    if (await canLaunch(url)) {
      await launch(
        url,
        forceSafariVC: false,
        forceWebView: false,
      );
    } else {
      throw 'Não foi possível acessar a url $url';
    }
  }
}
