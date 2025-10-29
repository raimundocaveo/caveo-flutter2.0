import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodel/welcome_viewmodel.dart';
import 'widgets/welcome_background_image.dart';
import 'widgets/welcome_button.dart';
import 'widgets/welcome_carousel.dart';
import 'widgets/welcome_content.dart';
import 'widgets/welcome_page_indicator.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    context.read<WelcomeViewModel>().preloadImages(context);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<WelcomeViewModel>(
      builder: (context, viewModel, child) {
        return Scaffold(
            resizeToAvoidBottomInset: false,
            body: Stack(
              children: [
                WelcomeBackgroundImage(
                  imagePath: viewModel.imageList[viewModel.current],
                  current: viewModel.current,
                  transitionDuration: WelcomeViewModel.transitionDuration,
                ),
                SafeArea(
                  child: WelcomeContent(
                    carousel: WelcomeCarousel(
                      controller: viewModel.controller,
                      itemCount: WelcomeViewModel.itemCount,
                      textList: viewModel.textList,
                      onPageChanged: viewModel.onPageChanged,
                    ),
                    pageIndicators: WelcomePageIndicators(
                      itemCount: WelcomeViewModel.itemCount,
                      currentIndex: viewModel.current,
                      progressVersion: viewModel.progressVersion,
                      progressDuration: WelcomeViewModel.progressDuration,
                      onProgressComplete: viewModel.onProgressComplete,
                      onIndicatorTap: viewModel.onIndicatorTap,
                    ),
                    button: const WelcomeButton(),
                  ),
                ),
              ],
            ),
          );  
        },
    );
  }
}
