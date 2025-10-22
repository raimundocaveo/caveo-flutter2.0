import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../../design-system/tokens.dart';
import '../../../design-system/ui/button.dart';
import '../../../design-system/ui/carousel/carousel_widget.dart';
import '../../../support/utils/constants.dart';

class AutomaticTransferCarouselScreen extends StatefulWidget {
  const AutomaticTransferCarouselScreen({super.key});

  @override
  State<AutomaticTransferCarouselScreen> createState() =>
      _AutomaticTransferCarouselScreenState();
}

class CarrouselItems {
  final String imagePath;
  final String title;
  final String description;

  CarrouselItems({
    required this.imagePath,
    required this.title,
    required this.description,
  });
}

class _AutomaticTransferCarouselScreenState
    extends State<AutomaticTransferCarouselScreen> {
  final CarouselSliderController _carouselController =
      CarouselSliderController();
  List<CarrouselItems> items = [
    CarrouselItems(
      imagePath: Constants.icAutomaticTransfer,
      title: 'Novidade para simplificar suas finanças',
      description:
          'Com a transferência automática, você recebe seu pagamento, nós reservamos o valor dos tributos e transferimos o restante para sua conta pessoal.',
    ),
    CarrouselItems(
      imagePath: Constants.icAutomaticTransfer2,
      title: 'Por que é um benefício?',
      description:
          'Em vez de você se preocupar em transferir seu recebimento para a sua conta pessoal manualmente, nós fazemos isso de forma automática.',
    ),
    CarrouselItems(
      imagePath: Constants.icAutomaticTransfer3,
      title: 'O controle é totalmente seu',
      description:
          'Ative e desative quando quiser. Você também pode transferir o valor reservado para tributos a qualquer momento.',
    ),
    CarrouselItems(
      imagePath: Constants.icAutomaticTransfer4,
      title: 'Ative e simplifique!',
      description:
          'Ative agora e aproveite a conveniência de ter o valor na sua conta pessoal de forma automática e sem preocupações.',
    ),
  ];
  var currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Tokens.colors.darkBackground.s500,
          automaticallyImplyLeading: false,
          leading: Visibility(
            visible: isLastItem,
            child: IconButton(
              icon: Icon(
                Icons.close,
                color: Tokens.colors.lightBackground.s500,
              ),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
        ),
        floatingActionButton: Visibility(
          visible: !isLastItem,
          child: FloatingActionButton(
            backgroundColor: Tokens.colors.darkBackground.s500,
            mini: true,
            onPressed: () async {
              if (isLastItem) {
                await Navigator.pushReplacementNamed(
                  context,
                  '/automatic_transfer/activation',
                );
                return;
              }
              await _carouselController.nextPage();
            },
            child: Icon(
              Icons.arrow_forward,
              color: Tokens.colors.lightBackground.s500,
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.6,
                width: double.infinity,
                child: Container(
                  color: Tokens.colors.darkBackground.s500,
                  padding: EdgeInsets.only(
                    bottom: Tokens.spacing.s16,
                    left: Tokens.spacing.s20,
                    right: Tokens.spacing.s20,
                  ),
                  child: CustomCarousel(
                    controller: _carouselController,
                    onPageChanged: (value) => setState(
                      () {
                        currentIndex = value;
                      },
                    ),
                    items: items
                        .map(
                          (item) => SvgPicture.asset(
                            item.imagePath,
                            width: double.infinity,
                            height: double.infinity,
                          ),
                        )
                        .toList(),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                  left: Tokens.spacing.s8,
                  right: Tokens.spacing.s8,
                  top: Tokens.spacing.s20,
                  bottom: Tokens.spacing.s40,
                ),
                child: AnimatedSwitcher(
                  duration: const Duration(
                    milliseconds: 400,
                  ),
                  transitionBuilder: (child, anim) => FadeTransition(
                    opacity: anim,
                    child: child,
                  ),
                  child: Column(
                    key: ValueKey<int>(currentIndex),
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        items[currentIndex].title,
                        style: Tokens.typography.heading01Bold.copyWith(
                          color: Tokens.colors.neutralDark.s600,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: Tokens.spacing.s8),
                      Text(
                        items[currentIndex].description,
                        style: Tokens.typography.paragraph01Regular.copyWith(
                          color: Tokens.colors.neutralDark.s600,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: Tokens.spacing.s16),
                      Visibility(
                        visible: isLastItem,
                        child: ButtonWidget(
                          text: 'Saber mais',
                          onPressed: () {
                            Navigator.pushReplacementNamed(
                              context,
                              '/automatic_transfer/activation',
                            );
                          },
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  bool get isLastItem => currentIndex == items.length - 1;
}
