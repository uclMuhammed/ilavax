import 'package:flutter/material.dart';

import '../../core.dart';

extension MyPadding on Widget {
  //
  Padding get smallPadding => Padding(
        padding: EdgeInsets.all(AppConstants.smallPadding),
        child: this,
      );
  //
  Padding get largePadding => Padding(
        padding: EdgeInsets.all(AppConstants.largePadding),
        child: this,
      );
  //
  Padding get defaultPadding => Padding(
        padding: EdgeInsets.all(AppConstants.defaultPadding),
        child: this,
      );
  //
  Padding get leftDefaultPadding => Padding(
        padding: EdgeInsets.only(left: AppConstants.defaultPadding),
        child: this,
      );
  //
  Padding get leftSmallPadding => Padding(
        padding: EdgeInsets.only(left: AppConstants.smallPadding),
        child: this,
      );
  //
  Padding get leftLargePadding => Padding(
        padding: EdgeInsets.only(left: AppConstants.largePadding),
        child: this,
      );
  //
  Padding get rightDefaultPadding => Padding(
        padding: EdgeInsets.only(right: AppConstants.defaultPadding),
        child: this,
      );
  //
  Padding get rightSmallPadding => Padding(
        padding: EdgeInsets.only(right: AppConstants.smallPadding),
        child: this,
      );
  //
  Padding get rightLargePadding => Padding(
        padding: EdgeInsets.only(right: AppConstants.largePadding),
        child: this,
      );
  //
  Padding get topDefaultPadding => Padding(
        padding: EdgeInsets.only(top: AppConstants.defaultPadding),
        child: this,
      );
  //
  Padding get topSmallPadding => Padding(
        padding: EdgeInsets.only(top: AppConstants.smallPadding),
        child: this,
      );
  //
  Padding get topLargePadding => Padding(
        padding: EdgeInsets.only(top: AppConstants.largePadding),
        child: this,
      );
  //
  Padding get bottomDefaultPadding => Padding(
        padding: EdgeInsets.only(bottom: AppConstants.defaultPadding),
        child: this,
      );
  //
  Padding get bottomSmallPadding => Padding(
        padding: EdgeInsets.only(bottom: AppConstants.smallPadding),
        child: this,
      );
  //
  Padding get bottomLargePadding => Padding(
        padding: EdgeInsets.only(bottom: AppConstants.largePadding),
        child: this,
      );
  //
  Padding get horizontalSmallPadding => Padding(
        padding: EdgeInsets.symmetric(horizontal: AppConstants.smallPadding),
        child: this,
      );
  //
  Padding get horizontalDefaultPadding => Padding(
        padding: EdgeInsets.symmetric(horizontal: AppConstants.defaultPadding),
        child: this,
      );
  //
  Padding get horizontalLargePadding => Padding(
        padding: EdgeInsets.symmetric(horizontal: AppConstants.largePadding),
        child: this,
      );
  //
  Padding get verticalSmallPadding => Padding(
        padding: EdgeInsets.symmetric(vertical: AppConstants.smallPadding),
        child: this,
      );
  //
  Padding get verticalDefaultPadding => Padding(
        padding: EdgeInsets.symmetric(vertical: AppConstants.defaultPadding),
        child: this,
      );
  //
  Padding get verticalLargePadding => Padding(
        padding: EdgeInsets.symmetric(vertical: AppConstants.largePadding),
        child: this,
      );
  //
  Padding paddingAll(double padding) => Padding(
        padding: EdgeInsets.all(padding),
        child: this,
      );
  //
  Padding paddingsymmetric(double horizontal, double vertical) => Padding(
        padding:
            EdgeInsets.symmetric(horizontal: horizontal, vertical: vertical),
        child: this,
      );
  //
  Padding paddingOnly(
          {double top = 0,
          double bottom = 0,
          double left = 0,
          double right = 0}) =>
      Padding(
        padding:
            EdgeInsets.only(top: top, bottom: bottom, left: left, right: right),
        child: this,
      );
  //
}

extension MyEdge on BuildContext {
  //
  EdgeInsets get edgeZero => EdgeInsets.zero;
  //
  EdgeInsets get edgeSmall => EdgeInsets.all(AppConstants.smallPadding);
  //
  EdgeInsets get edgeDefault => EdgeInsets.all(AppConstants.defaultPadding);
  //
  EdgeInsets get edgeLarge => EdgeInsets.all(AppConstants.largePadding);
  //
  EdgeInsets edgeAll(double value) => EdgeInsets.all(value);
  //
  EdgeInsets edgeOnly(
          {double left = 0,
          double right = 0,
          double top = 0,
          double bottom = 0}) =>
      EdgeInsets.only(
        left: left,
        right: right,
        top: top,
        bottom: bottom,
      );
  //
  EdgeInsets edgeSymmetric({double vertical = 0, double horizontal = 0}) =>
      EdgeInsets.symmetric(
        vertical: vertical,
        horizontal: horizontal,
      );
  //
  EdgeInsets edgeHorizontal(double value) =>
      EdgeInsets.symmetric(horizontal: value);
  //
  EdgeInsets edgeVertical(double value) =>
      EdgeInsets.symmetric(vertical: value);
  //
}
