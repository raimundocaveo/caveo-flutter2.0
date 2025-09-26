import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../design-system/tokens.dart';
import '../../support/utils/constants.dart';

class AutomaticTransferCarouselScreen extends StatefulWidget {
  const AutomaticTransferCarouselScreen({super.key});

  @override
  State<AutomaticTransferCarouselScreen> createState() =>
      _AutomaticTransferCarouselScreenState();
}

class _AutomaticTransferCarouselScreenState
    extends State<AutomaticTransferCarouselScreen> {
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: Tokens.colors.darkBackground.s500,
        body: SingleChildScrollView(
          child: SafeArea(
            child: Column(
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.7,
                  width: double.infinity,
                  child: Container(
                    color: Tokens.colors.darkBackground.s500,
                    padding: EdgeInsets.only(
                      top: Tokens.spacing.s16,
                      bottom: Tokens.spacing.s16,
                      left: Tokens.spacing.s16,
                      right: Tokens.spacing.s16,
                    ),
                    child: CarouselSlider.builder(
                      itemCount: 1,
                      options: CarouselOptions(
                        viewportFraction: 1,
                        height: MediaQuery.of(context).size.height * 0.7,
                      ),
                      itemBuilder: (context, index, realIndex) {
                        return SizedBox.expand(
                          child: SvgPicture.asset(
                            Constants.icAutomaticTransfer,
                            fit: BoxFit.cover, // garante ocupar todo o espaço
                            width: double.infinity,
                            height: double.infinity,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                Container(
                  width: 20,
                  height: 2.0,
                  decoration: BoxDecoration(
                    color: (Theme.of(context).brightness == Brightness.dark
                        ? Colors.white
                        : Colors.white),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
