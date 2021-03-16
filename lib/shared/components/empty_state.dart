import 'package:flutter/material.dart';

// ignore: must_be_immutable
class EmptyState extends StatelessWidget {
  final String imagePath;
  final String message;
  final Function onRefresh;

  const EmptyState(
      {Key key, @required this.message, this.imagePath, this.onRefresh})
      : super(key: key);

  String get emptyStateImage {
    return this.imagePath != null ? this.imagePath : 'assets/servico-empty.png';
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        buildRefreshIndicator(),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Container(
              padding: EdgeInsets.only(bottom: 36.0, left: 36.0, right: 36.0),
              child: emptyStateImage != ''
                  ? Image(
                      image: AssetImage(emptyStateImage),
                    )
                  : null,
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 36.0),
              child: RichText(
                textAlign: TextAlign.center,
                text: new TextSpan(
                    style: new TextStyle(
                      fontSize: 14.0,
                      color: Colors.black,
                    ),
                    children: <TextSpan>[
                      TextSpan(
                          text: message,
                          style: Theme.of(context).textTheme.subtitle2),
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
          if (this.onRefresh != null) {
            this.onRefresh();
          }
        });
  }
}
