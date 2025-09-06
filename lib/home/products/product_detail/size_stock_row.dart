import 'package:flutter/material.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';

class SizeStockRow extends StatelessWidget {
  const SizeStockRow({super.key, required this.size, required this.stock});
  final String size;
  final String stock;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Size',
              style: CHIStyles.mdNormalStyle.copyWith(color: Colors.grey),
            ),
            Text(
              'Stock',
              style: CHIStyles.mdNormalStyle.copyWith(color: Colors.grey),
            ),
          ],
        ),
        40.spaceX,
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(size, style: CHIStyles.mdBoldStyle),
            Text(stock, style: CHIStyles.mdBoldStyle),
          ],
        ),
      ],
    );
  }
}
