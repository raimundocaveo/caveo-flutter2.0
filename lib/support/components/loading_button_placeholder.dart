import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../styles/app_colors.dart';

class LoadingButtonPlaceholder extends StatelessWidget {
  const LoadingButtonPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return const FittedBox(
      child: SpinKitThreeBounce(size: 30, color: AppColors.white),
    );
  }
}
