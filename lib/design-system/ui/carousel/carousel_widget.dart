import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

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
        const indicatorHeight = 28.0;
        final carouselHeight = constraints.maxHeight - indicatorHeight;

        return Column(
          children: [
            SizedBox(
              height: carouselHeight > 0 ? carouselHeight : 0,
              width: double.infinity,
              child: CarouselSlider.builder(
                carouselController: widget.controller,
                itemCount: widget.items.length,
                options: CarouselOptions(
                  enableInfiniteScroll: false,
                  viewportFraction: 1,
                  height: carouselHeight > 0 ? carouselHeight : 0,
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
                    height: carouselHeight > 0 ? carouselHeight : 0,
                    child: widget.items[index],
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            CarouselIndicator(
              count: widget.items.length,
              currentIndex: _current,
            ),
          ],
        );
      },
    );
  }
}

class CarouselIndicator extends StatelessWidget {
  final int count;
  final int currentIndex;

  const CarouselIndicator({
    super.key,
    required this.count,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8.0,
      alignment: WrapAlignment.center,
      children: List.generate(count, (index) {
        final isActive = index == currentIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
          width: isActive ? 20.0 : 5.0,
          height: 4.0,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(isActive ? 0.9 : 0.3),
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}
