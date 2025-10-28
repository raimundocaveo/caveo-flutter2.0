import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class WelcomeViewModel extends ChangeNotifier {
  static const int itemCount = 3;
  static const Duration progressDuration = Duration(seconds: 5);
  static const Duration transitionDuration = Duration(milliseconds: 600);

  final List<String> textList = [
    'Emita notas fiscais ilimitadas de forma rápida e fácil',
    'Controle seu faturamento, saiba quanto você está ganhando e organize suas finanças',
    'Organize plantões, gerencie tributos e acesse relatórios mensais em um só lugar',
  ];

  final List<String> imageList = [
    'https://caveo-static.pages.dev/images/welcome_screen_1.png',
    'https://caveo-static.pages.dev/images/welcome_screen_2.png',
    'https://caveo-static.pages.dev/images/welcome_screen_3.png',
  ];

  int _current = 0;
  int get current => _current;

  int _progressVersion = 0;
  int get progressVersion => _progressVersion;

  final CarouselSliderController controller = CarouselSliderController();

  void onPageChanged(int index) {
    if (_current != index) {
      _current = index;
      _progressVersion++;
      notifyListeners();
    }
  }

  void onProgressComplete() {
    if (_current < itemCount - 1) {
      controller.nextPage(
        duration: transitionDuration,
        curve: Curves.easeInOutCubic,
      );
    } else {
      controller.animateToPage(
        0,
        duration: transitionDuration,
        curve: Curves.easeInOutCubic,
      );
    }
  }

  void onIndicatorTap(int index) {
    controller.animateToPage(index);
    _progressVersion++;
    notifyListeners();
  }

  void preloadImages(BuildContext context) {
    for (final imagePath in imageList) {
      precacheImage(
        CachedNetworkImageProvider(imagePath),
        context,
      );
    }
  }
}
