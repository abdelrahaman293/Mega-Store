import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'app_shimmer.dart';

/// A network image on a soft tile, with a shimmer while it loads and an icon
/// if it fails. Fills the space its parent gives it.
class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({
    super.key,
    required this.url,
    this.radius = 16,
    this.semanticLabel,
  });

  final String url;
  final double radius;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: ColoredBox(
        color: AppColors.surface,
        child: Image.network(
          url,
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.contain,
          semanticLabel: semanticLabel,
          frameBuilder: (_, child, frame, wasSynchronouslyLoaded) {
            if (wasSynchronouslyLoaded || frame != null) return child;
            return const AppShimmer(child: ShimmerBox(radius: 0));
          },
          errorBuilder: (_, _, _) => const Center(
            child: Icon(
              Icons.image_not_supported_outlined,
              color: AppColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
