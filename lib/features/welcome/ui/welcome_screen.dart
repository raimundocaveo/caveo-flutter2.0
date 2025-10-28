import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

import '../../../design-system/ui/button.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  static const int _itemCount = 3;
  static const double _indicatorHeight = 2.0;
  static const double _indicatorSpacing = 8.0;
  static const double _activeOpacity = 0.9;
  static const double _inactiveOpacity = 0.3;

  final List<String> textList = [
    'Emita notas fiscais ilimitadas de forma rápida e fácil',
    'Controle seu faturamento, saiba quanto você está ganhando e organize suas finanças',
    'Organize plantões, gerencie tributos e acesse relatórios mensais em um só lugar',
  ];

  final List<String> imageList = [
    'assets/images/png/welcome_screen_1.png',
    'assets/images/png/welcome_screen_2.png',
    'assets/images/png/welcome_screen_3.png',
  ];

  int _current = 0;
  final CarouselSliderController _controller = CarouselSliderController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _preloadImages();
  }

  void _preloadImages() {
    for (final imagePath in imageList) {
      precacheImage(AssetImage(imagePath), context);
    }
  }

  void _onPageChanged(int index) {
    if (_current != index) {
      setState(() {
        _current = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          _buildBackgroundImage(),
          _buildContent(),
        ],
      ),
    );
  }

  Widget _buildBackgroundImage() {
    return Positioned.fill(
      child: Stack(
        fit: StackFit.expand,
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 700),
            transitionBuilder: (Widget child, Animation<double> animation) {
              return FadeTransition(
                opacity: animation,
                child: child,
              );
            },
            layoutBuilder: (currentChild, previousChildren) {
              return Stack(
                fit: StackFit.expand,
                children: <Widget>[
                  ...previousChildren,
                  if (currentChild != null) currentChild,
                ],
              );
            },
            child: ColorFiltered(
              colorFilter: ColorFilter.mode(
                const Color(0xFF1E3A8A).withOpacity(0.4),
                BlendMode.overlay,
              ),
              child: Image.asset(
                imageList[_current],
                key: ValueKey<int>(_current),
                fit: BoxFit.cover,
                gaplessPlayback: true,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    return Align(
      alignment: Alignment.topCenter,
      child: SafeArea(
        maintainBottomViewPadding: true,
        minimum: const EdgeInsets.only(
          top: 16,
          left: 16,
          right: 16,
          bottom: 48,
        ),
        child: Column(
          children: [
            Expanded(child: _buildCarousel()),
            _buildPageIndicators(),
            const SizedBox(height: 16),
            _buildStartButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildCarousel() {
    return CarouselSlider.builder(
      carouselController: _controller,
      itemCount: _itemCount,
      itemBuilder: (context, index, realIndex) {
        return SizedBox.expand(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 24),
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
        onPageChanged: (index, reason) => _onPageChanged(index),
        disableCenter: true,
        autoPlay: true,
        viewportFraction: 1,
      ),
    );
  }

  Widget _buildPageIndicators() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final itemWidth =
            (constraints.maxWidth - (_itemCount - 1) * _indicatorSpacing) /
                _itemCount;

        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_itemCount, (index) {
            final isActive = _current == index;
            return GestureDetector(
              onTap: () => _controller.animateToPage(index),
              child: Container(
                width: itemWidth,
                height: _indicatorHeight,
                margin: EdgeInsets.only(
                  right: index < _itemCount - 1 ? _indicatorSpacing : 0,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(
                    isActive ? _activeOpacity : _inactiveOpacity,
                  ),
                  borderRadius: BorderRadius.circular(_indicatorHeight),
                ),
              ),
            );
          }),
        );
      },
    );
  }

  Widget _buildStartButton() {
    return ButtonWidget(
      onPressed: () {
        Navigator.pushNamed(context, '/login');
      },
      text: 'Começar agora',
      variant: ButtonVariant.secondary,
    );
  }
}
