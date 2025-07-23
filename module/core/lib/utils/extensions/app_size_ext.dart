import 'package:flutter/material.dart';

extension AppSizeExt on BuildContext {
  //
  double get appHeight => MediaQuery.of(this).size.height;
  //
  double get appWidth => MediaQuery.of(this).size.width;
  //
  double get aspectRatio => MediaQuery.of(this).size.aspectRatio;
  //
  double get textScaleFactor => MediaQuery.of(this).textScaleFactor;
  //
  double get pixelRatio => MediaQuery.of(this).devicePixelRatio;
  //
}
