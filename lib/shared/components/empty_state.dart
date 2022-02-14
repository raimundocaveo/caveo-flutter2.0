import 'package:flutter/material.dart';

import '../utils/app_text_styles.dart';

class EmptyState extends StatelessWidget {
  final String imagePath;
  final String message;
  final Function onRefresh;

  const EmptyState(
      {Key key, @required this.message, this.imagePath, this.onRefresh})
      : super(key: key);

  String get emptyStateImage {
    return imagePath ?? 'assets/servico-empty.png';
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        buildRefreshIndicator(),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              padding: const EdgeInsets.only(bottom: 36.0, left: 60.0, right: 60.0),
              child: emptyStateImage != '' ? Image(image: AssetImage(emptyStateImage)): null),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 36.0),
              child: RichText(
                textAlign: TextAlign.center,
                text:  TextSpan(
                    style:   TextStyles.label_16sp,
                    children: <TextSpan>[
                      TextSpan(
                          text: message,
                          style: TextStyles.label_16sp,),
                    ]),
              ),
            )
          ],
        ),
      ],
    );
  }

  RefreshIndicator buildRefreshIndicator() {
    return RefreshIndicator(
        child: Column(
          children: [
            Expanded(
              child: ListView(),
            ),
          ],
        ),
        onRefresh: () async {
          if (onRefresh != null) {
            onRefresh();
          }
        });
  }
}
