import 'package:flutter/material.dart';
import 'package:men_store/core/widgets/app_shimmer.dart';

class AddressShimmer extends StatelessWidget {
  const AddressShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return AppShimmer(
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 6,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (_, _) => const Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              ShimmerBox(width: 44, height: 44, radius: 22),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ShimmerBox(width: 120, height: 16),
                    SizedBox(height: 10),
                    ShimmerBox(width: double.infinity, height: 12),
                  ],
                ),
              ),
              SizedBox(width: 16),
              ShimmerBox(width: 24, height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
