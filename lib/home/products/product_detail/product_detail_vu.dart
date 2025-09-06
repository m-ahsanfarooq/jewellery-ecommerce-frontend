import 'package:ecommerce_frontend/home/products/products.dart';
import 'package:flutter/material.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';

import 'size_stock_row.dart';

class ProductDetailVU extends StatelessWidget {
  const ProductDetailVU({super.key, required this.product});
  final Product product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: 16.padX,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: 8.padAll,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Product Details',
                      style: CHIStyles.lgBoldStyle,
                    ),
                  ),
                  IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(
                        Icons.close,
                        color: Colors.grey,
                      )),
                ],
              ),
            ),
            const Divider(
              color: Colors.grey,
              height: 0,
            ),
            8.spaceY,
            Text(
              'Color',
              style: CHIStyles.xlSemiBoldStyle,
            ),
            12.spaceY,
            Padding(
              padding: 8.padX,
    child: Chip(
      label: Text(
        (product.productVariants != null && product.productVariants!.isNotEmpty)
            ? (product.productVariants!.first.color?.color ?? '')
            : 'No color',
      ),
    ),
            ),
            8.spaceY,
            Text(
              'Categories',
              style: CHIStyles.xlSemiBoldStyle,
            ),
            4.spaceY,
            SizedBox(
              height: 80,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  ...product.categories!.map((e) => Padding(
                        padding: 8.padAll,
                        child: Chip(
                          label: Text(e.name!),
                        ),
                      ))
                ],
              ),
            ),
            8.spaceY,
            Text(
              'Product Variants',
              style: CHIStyles.xlSemiBoldStyle,
            ),
            12.spaceY,
            SizedBox(
              height: 80,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  ...product.productVariants!.map((e) => Padding(
                        padding: 8.padAll,
                        child: Chip(
                          label: SizeStockRow(
                              size: e.size!.size!, stock: e.stock.toString()),
                        ),
                      ))
                ],
              ),
            ),
            // Expanded(
            //   child: ListView.builder(
            //       itemCount: product.productVariants?.length,
            //       itemBuilder: (context, index) {
            //         return
            //       }),
            // )
          ],
        ),
      ),
    );
  }
}
