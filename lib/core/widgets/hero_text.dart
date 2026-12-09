import 'package:flutter/material.dart';

/// A single line of text that flies between routes, scaling with the flight.
class HeroText extends StatelessWidget {
  const HeroText({
    super.key,
    required this.tag,
    required this.text,
    required this.style,
  });

  final String tag;
  final String text;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: tag,
      transitionOnUserGestures: true,
      // The flight runs in the overlay, outside any Scaffold, and its size
      // sits between both ends: provide a Material and scale the text to fit.
      flightShuttleBuilder: (_, _, _, _, toHeroContext) => Material(
        type: MaterialType.transparency,
        child: FittedBox(child: (toHeroContext.widget as Hero).child),
      ),
      child: Text(text, maxLines: 1, style: style),
    );
  }
}
