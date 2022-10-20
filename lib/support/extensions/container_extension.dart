import 'package:flutter/material.dart';

extension Scroll on Container {
  Widget scrollable({required bool isScrollable}) {
    if (isScrollable) return SingleChildScrollView(child: this);
    return this;
  }
}
