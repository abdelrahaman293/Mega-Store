import 'package:flutter/material.dart';
import 'package:men_store/features/onboarding/models/onboarding_model.dart';

class OnboardingPageItem extends StatelessWidget {
  const OnboardingPageItem({
    super.key,
    required this.model,
    this.heroTag,
  });

  final OnboardingModel model;

  /// Set on one page only: a tag must be unique within the route.
  final String? heroTag;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          HeroMode(
            enabled: heroTag != null,
            child: Hero(
              tag: heroTag ?? model.title,
              child: Container(
                height: 160,
                width: 160,
                decoration: BoxDecoration(
                  color: const Color(0xFF1E56B5).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  model.icon,
                  size: 80,
                  color: const Color(0xFF1E56B5),
                ),
              ),
            ),
          ),
          const SizedBox(height: 40),
          Text(
            model.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1A1A),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            model.description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 15,
              color: Colors.grey,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}