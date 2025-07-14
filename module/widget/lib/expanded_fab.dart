import 'dart:math' as math;

import 'package:core/core.dart';
import 'package:flutter/material.dart';

class ExpandedFab extends StatefulWidget {
  final List<Widget> children;

  const ExpandedFab({
    super.key,
    this.children = const [],
  });

  @override
  State<StatefulWidget> createState() => ExpandedFabState();
}

class ExpandedFabState extends State<ExpandedFab> with TickerProviderStateMixin {
  late final AnimationController _controller;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          curve: Curves.bounceIn,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: widget.children.asMap().entries.map(
              (entry) {
                final index = entry.key;
                final child = entry.value;

                return AnimatedBuilder(
                  animation: _controller,
                  builder: (context, _) {
                    final delay = index * 0.1;
                    final animationValue = math.max(
                      0.0,
                      math.min(
                        1.0,
                        (_controller.value - delay) / (1 - delay),
                      ),
                    );
                    return Transform.translate(
                      offset: Offset(20 * (1 - animationValue), 50 * (1 - animationValue)),
                      child: Transform.scale(
                        scale: 0.1 + (0.9 * animationValue),
                        child: Opacity(
                          opacity: animationValue,
                          child: child.verticalSmallPadding,
                        ),
                      ),
                    );
                  },
                );
              },
            ).toList(),
          ),
        ),
        FloatingActionButton(
          backgroundColor: Theme.of(context).colorScheme.tertiary,
          onPressed: _toggle,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Transform.rotate(
                angle: _controller.value * math.pi / 4,
                child: Icon(
                  Icons.add,
                  size: _isExpanded ? 36 : 30,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
