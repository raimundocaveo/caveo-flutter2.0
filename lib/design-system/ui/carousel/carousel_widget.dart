import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

import '../../tokens.dart';
import 'carousel_indicator_widget.dart';

class CustomCarousel extends StatefulWidget {
  final List<Widget> items;
  final CarouselSliderController? controller;
  final ValueChanged<int>? onPageChanged;

  const CustomCarousel({
    super.key,
    required this.items,
    this.controller,
    this.onPageChanged,
  });

  @override
  State<CustomCarousel> createState() => _CustomCarouselState();
}

class _CustomCarouselState extends State<CustomCarousel> {
  int _current = 0;
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final indicatorHeight = Tokens.spacing.s28;
        final carouselHeight = constraints.maxHeight - indicatorHeight;
        final validatedHeight = carouselHeight > 0 ? carouselHeight : 0.0;

        return Column(
          children: [
            SizedBox(
              height: validatedHeight,
              width: double.infinity,
              child: CarouselSlider.builder(
                carouselController: widget.controller,
                itemCount: widget.items.length,
                options: CarouselOptions(
                  enableInfiniteScroll: false,
                  viewportFraction: 1,
                  height: validatedHeight,
                  onPageChanged: (index, reason) {
                    setState(() {
                      _current = index;
                      widget.onPageChanged?.call(index);
                    });
                  },
                ),
                itemBuilder: (context, index, realIndex) {
                  return SizedBox(
                    width: double.infinity,
                    height: validatedHeight,
                    child: widget.items[index],
                  );
                },
              ),
            ),
            SizedBox(height: Tokens.spacing.s8),
            CarouselIndicatorWidget(
              count: widget.items.length,
              currentIndex: _current,
            ),
          ],
        );
      },
    );
  }
}
