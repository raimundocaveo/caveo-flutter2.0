import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

import '../../../design-system/ui/button.dart';
import '../../../shared/services/survicate/survicate_service.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  final List<String> textList = [
    'Controle seu faturamento, saiba quanto você está ganhando e organize suas finanças',
    'Emita notas fiscais ilimitadas de forma rápida e fácil',
    'Organize plantões, gerencie tributos e acesse relatórios mensais em um só lugar',
  ];

  int _current = 0;

  final CarouselSliderController _controller = CarouselSliderController();

  late final AnimationController _animationController;
  late final Animation<double> _animation;
  bool _isImageLoaded = false;
  ImageStreamListener? _imageStreamListener;

  @override
  void initState() {
    super.initState();

    // ✅ REMOVIDO: SurvicateService.enterScreen('WelcomeScreen')
    // Agora é rastreado automaticamente pelo SurvicateRouteObserver

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _animation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeIn,
    );

    const image = AssetImage('assets/images/png/welcome_screen_1.png');
    _imageStreamListener = ImageStreamListener((_, _) {
      if (mounted) {
        setState(() => _isImageLoaded = true);
        _animationController.forward();
      }
    });
    image
        .resolve(const ImageConfiguration())
        .addListener(_imageStreamListener!);
  }

  @override
  void dispose() {
    _animationController.dispose();

    if (_imageStreamListener != null) {
      const image = AssetImage('assets/images/png/welcome_screen_1.png');
      image
          .resolve(const ImageConfiguration())
          .removeListener(_imageStreamListener!);
    }

    // ✅ REMOVIDO: SurvicateService.leaveScreen('WelcomeScreen')
    // Agora é rastreado automaticamente pelo SurvicateRouteObserver

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          Positioned.fill(
            child: _isImageLoaded
                ? FadeTransition(
                    alwaysIncludeSemantics: true,
                    opacity: _animation,
                    child: Image.asset(
                      'assets/images/png/welcome_screen_1.png',
                      fit: BoxFit.cover,
                    ),
                  )
                : const SizedBox.shrink(),
          ),
          Align(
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
                  Expanded(
                    child: CarouselSlider.builder(
                      carouselController: _controller,
                      itemCount: 3,
                      itemBuilder: (ctx, index, realIdx) {
                        return SizedBox.expand(
                          child: Container(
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
                        onPageChanged: (index, reason) {
                          setState(() {
                            _current = index;
                          });
                        },
                        disableCenter: true,
                        autoPlay: true,
                        viewportFraction: 1,
                      ),
                    ),
                  ),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final itemWidth = constraints.maxWidth / 3 - 16;
                      return Wrap(
                        spacing: 8.0,
                        runSpacing: 8.0,
                        alignment: WrapAlignment.center,
                        children: textList.asMap().entries.map((entry) {
                          final isActive = _current == entry.key;
                          return GestureDetector(
                            onTap: () => _controller.animateToPage(entry.key),
                            child: Container(
                              width: itemWidth,
                              height: 2.0,
                              decoration: BoxDecoration(
                                color:
                                    (Theme.of(context).brightness ==
                                                Brightness.dark
                                            ? Colors.white
                                            : Colors.white)
                                        .withAlpha(isActive ? 230 : 77),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          );
                        }).toList(),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  ButtonWidget(
                    onPressed: () {
                      // Dispara o evento do Survicate para exibir a pesquisa
                      SurvicateService.invokeEvent('botao_comecar_clicado');

                      Navigator.pushNamed(context, '/login');
                    },
                    text: 'Começar',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
