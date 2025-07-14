import 'package:flutter/material.dart';
export '';

extension MyAnimatedWidget on Widget {
  AnimatedSlide get slideToLeft => AnimatedSlide(
        offset: const Offset(-1, 0),
        duration: const Duration(milliseconds: 300),
        child: this,
      );
  AnimatedSlide get slideToRight => AnimatedSlide(
        offset: const Offset(1, 0),
        duration: const Duration(milliseconds: 300),
        child: this,
      );
  AnimatedSlide get slideToTop => AnimatedSlide(
        offset: const Offset(0, -1),
        duration: const Duration(milliseconds: 300),
        child: this,
      );
  AnimatedSlide get slideToBottom => AnimatedSlide(
        offset: const Offset(0, 1),
        duration: const Duration(milliseconds: 300),
        child: this,
      );

  AnimatedScale scale({
    required double scale,
    required Curve curve,
    required Duration duration,
  }) =>
      AnimatedScale(
        scale: scale,
        curve: curve,
        duration: duration,
        child: this,
      );

  AnimatedSlide slide({
    required Curve curve,
    required Duration duration,
    Offset? offset,
  }) {
    return AnimatedSlide(
      offset: Offset.zero,
      duration: const Duration(milliseconds: 300),
      child: this,
    );
  }

  AnimatedOpacity opacity({
    required Curve curve,
    required Duration duration,
    double? opacity,
  }) {
    return AnimatedOpacity(
      opacity: opacity ?? 1,
      duration: duration,
      child: this,
    );
  }

  Widget animatedAllInOne({
    required Curve curve,
    required Duration duration,
    double? scale,
    Offset? offset,
    double? opacity,
    double? height,
    double? width,
  }) {
    return AnimatedContainer(
      duration: duration,
      curve: curve,
      height: height,
      width: width,
      child: AnimatedSlide(
        offset: offset ?? Offset.zero,
        duration: duration,
        child: AnimatedScale(
          scale: scale ?? 1,
          duration: duration,
          child: AnimatedOpacity(
            opacity: opacity ?? 1,
            duration: duration,
            child: this,
          ),
        ),
      ),
    );
  }
}
