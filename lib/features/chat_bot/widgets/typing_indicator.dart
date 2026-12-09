import 'package:flutter/material.dart';
import 'package:men_store/core/widgets/app_shimmer.dart';

/// Placeholder bubble shown while the assistant writes its reply.
class TypingIndicator extends StatelessWidget {
  const TypingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Assistant is typing',
      child: const Align(
        alignment: Alignment.centerLeft,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          child: AppShimmer(
            child: ShimmerBox(width: 120, height: 44, radius: 20),
          ),
        ),
      ),
    );
  }
}
