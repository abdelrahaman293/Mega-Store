import 'package:flutter/material.dart';
import 'package:men_store/core/widgets/app_shimmer.dart';

class CartViewShimmer extends StatelessWidget {
  const CartViewShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return AppShimmer(
      child: Column(
        children: [
          const SizedBox(height: 24),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 4,
              separatorBuilder: (_, _) => const SizedBox(height: 16),
              itemBuilder: (_, _) => const _CartItemShimmer(),
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(24, 24, 24, 32),
            child: Column(
              children: [
                _SummaryRowShimmer(),
                SizedBox(height: 14),
                _SummaryRowShimmer(),
                SizedBox(height: 14),
                _SummaryRowShimmer(),
                SizedBox(height: 24),
                ShimmerBox(width: double.infinity, height: 56, radius: 14),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CartItemShimmer extends StatelessWidget {
  const _CartItemShimmer();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 112,
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Row(
          children: [
            ShimmerBox(width: 88, height: 88, radius: 10),
            SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ShimmerBox(width: 150, height: 16),
                  SizedBox(height: 10),
                  ShimmerBox(width: 70, height: 12),
                  Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ShimmerBox(width: 60, height: 16),
                      ShimmerBox(width: 80, height: 34, radius: 8),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryRowShimmer extends StatelessWidget {
  const _SummaryRowShimmer();

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        ShimmerBox(width: 90, height: 14),
        ShimmerBox(width: 70, height: 14),
      ],
    );
  }
}
