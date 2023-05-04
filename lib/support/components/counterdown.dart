import 'dart:async';

import 'package:flutter/widgets.dart';

import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';

class Counterdown extends StatefulWidget {
  final VoidCallback onFinishedTimer;

  const Counterdown({
    Key? key,
    required this.onFinishedTimer,
  }) : super(key: key);

  @override
  State<Counterdown> createState() => _CounterdownState();
}

class _CounterdownState extends State<Counterdown> {
  late Timer timer;

  // Initial Settings Counterdown
  var minutes = 4;
  var seconds = 59;

  @override
  void initState() {
    super.initState();
    _initCounter();
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      '$minutes:${seconds.toString().padLeft(2, '0')}',
      style: AppFonts.golosTextRegular(
        14,
        AppColors.baseBlue01,
      ),
    );
  }

  void _initCounter() {
    var count = 0;

    timer = Timer.periodic(const Duration(milliseconds: 1000), (timer) {
      count += 1;
      seconds = 60 - count;

      if (seconds == 0) {
        minutes -= 1;
        count = 0;
      }
      if (minutes + seconds == 0) {
        timer.cancel();
        widget.onFinishedTimer();
      }

      setState(() {});
    });
  }
}
