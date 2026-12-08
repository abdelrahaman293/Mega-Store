import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_style.dart';
import 'summary_row.dart';

class OrderSummary extends StatelessWidget {
  const OrderSummary({
    super.key,
    required this.subtotal,
    required this.total,
  });

  final double subtotal;
  final double total;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xffEAEAEA),
        ),
      ),
      child:  Column(
        children: [
          SummaryRow(
            title: 'Subtotal',
            value: '\$${subtotal.toStringAsFixed(2)}',
          ),
          SizedBox(height: 14),SummaryRow(
            title: 'VAT (%)',
            value: '\$0.00',
          ),
          SizedBox(height: 14),
          SummaryRow(
            title: 'Shipping Cost',
            value: '\$40',
          ),
          SizedBox(height: 14),
          Divider(),
          SizedBox(height: 14),
          SummaryRow(
            title: 'Total',
            value: '\$${total.toStringAsFixed(2)}',
            isTotal: true,
          ),
        ],
      ),
    );
  }
}