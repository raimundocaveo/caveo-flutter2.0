import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

import '../../../design-system/ui/button.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  // Constants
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

  late final AnimationController _animationController;
  late final Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );

    // Start the animation immediately
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    if (_current != index) {
      setState(() {
        _current = index;
      });

      // Restart animation for image transition
      _animationController.reset();
      _animationController.forward();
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
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Image.asset(
          imageList[_current],
          key: ValueKey<int>(_current), // Force rebuild on change
          fit: BoxFit.cover,
        ),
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
