import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/home_app_provider.dart';
import '../utils/app_text_styles.dart';

class TaxesCounterWidget extends StatelessWidget {
  const TaxesCounterWidget({Key key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return _taxesCounterBuilder(context);
  }

  Widget _taxesCounterBuilder(BuildContext context) {
    return Consumer<HomeAppProvider>(builder: (context, contador, child) {
      return FutureBuilder<String>(
          future: contador.getCounter(context),
          builder: (context, AsyncSnapshot<String> snapshot) {
            if (snapshot.hasData) {
              final item = snapshot.data;
              if (item != '0') {
                return _buildIconCounter(item);
              } else {
                return Container();
              }
            } else if (snapshot.hasError) {
              return Container();
            }
            return Container();
          });
    });
  }

  Widget _buildIconCounter(String item) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Icon(
          Icons.circle,
          color: Colors.white,
          size: 27,
        ),
        Icon(
          Icons.circle,
          color: Colors.red,
          size: 22,
        ),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            item,
            style: TextStyles.subtitleLight.copyWith(fontSize: 12),
          ),
        ),
      ],
    );
  }
}
