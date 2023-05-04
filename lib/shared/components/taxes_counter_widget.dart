import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../support/styles/app_colors.dart';
import '../../support/styles/app_fonts.dart';
import '../providers/home_app_provider.dart';

class TaxesCounterWidget extends StatelessWidget {
  const TaxesCounterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return _taxesCounterBuilder(context);
  }

  Widget _taxesCounterBuilder(BuildContext context) {
    return Consumer<HomeAppProvider>(
      builder: (context, contador, child) {
        final pendingTaxesCounter = contador.getCounter(context);
        return FutureBuilder<int>(
          future: pendingTaxesCounter,
          builder: (context, AsyncSnapshot<int> snapshot) {
            if (snapshot.hasData) {
              final item = snapshot.data;

              if (item == null) return Container();

              if (item == 0) return Container();

              return _buildIconCounter(item);
            } else if (snapshot.hasError) {
              return Container();
            }
            return Container();
          },
        );
      },
    );
  }

  Widget _buildIconCounter(int item) {
    return Stack(
      alignment: Alignment.center,
      children: [
        const Icon(
          Icons.circle,
          color: Colors.white,
          size: 27,
        ),
        const Icon(
          Icons.circle,
          color: Colors.red,
          size: 22,
        ),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            item.toString(),
            style: AppFonts.golosTextMedium(12, AppColors.white),
          ),
        ),
      ],
    );
  }
}
