import 'package:flutter/foundation.dart';

class HomeAppProvider extends ChangeNotifier {
  String urlAvatarImage = '';
  String crmNumber = '';

  Future updateAvatar(String newUrl) async {
    urlAvatarImage = newUrl;
    notifyListeners();
  }
}
