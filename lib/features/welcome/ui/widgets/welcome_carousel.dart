import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';

class WelcomeCarousel extends StatelessWidget {
  final CarouselSliderController controller;
  final int itemCount;
  final List<String> textList;
  final Function(int) onPageChanged;

  const WelcomeCarousel(
      {super.key,
      required this.controller,
      required this.itemCount,
      required this.textList,
      required this.onPageChanged});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider.builder(
      carouselController: controller,
      itemCount: itemCount,
      itemBuilder: (context, index, realIndex) {
        return SizedBox.expand(
          child: Padding(
            padding: EdgeInsets.only(bottom: Tokens.spacing.s24),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Text(
                textList[index],
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  height: 32 / 24,
                  letterSpacing: -0.48,
                ),
              ),
            ),
          ),
        );
      },
      options: CarouselOptions(
        padEnds: false,
        onPageChanged: (index, reason) => onPageChanged(index),
        disableCenter: true,
        viewportFraction: 1,
      ),
    );
  }
}
