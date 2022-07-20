import 'package:url_launcher/url_launcher.dart';

import '../../support/utils/event_trigger.dart';

class LaunchUrl {
  static Future<void> launchInBrowser(String url) async {
    EventTrigger.triggerEvent(event: Event.visualizou_ajuda);
    final newUrl = Uri.parse(url);
    if (!await launchUrl(
      newUrl,
      mode: LaunchMode.externalApplication,
    )) {
      throw 'Could not launch $url';
    }
  }
}
