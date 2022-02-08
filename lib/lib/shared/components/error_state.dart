import 'package:flutter/widgets.dart';

class ErrorState extends StatelessWidget {
  static generic({Object error}) {
    if (error != null) print(error);
    return new ErrorState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
        child: Text("Ops! Ocorreu um erro"),
      ),
    );
  }
}
