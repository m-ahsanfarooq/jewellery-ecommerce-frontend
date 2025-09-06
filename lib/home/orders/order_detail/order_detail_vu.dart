import 'package:flutter/material.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';

import '../../utils/helpers.dart';
import '../orders.dart';

class OrderDetailVU extends StatelessWidget {
  const OrderDetailVU({super.key, required this.order});
  final Order order;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: 8.padAll,
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Order Details',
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
            'Order Items',
            style: CHIStyles.xlSemiBoldStyle,
          ),
          8.spaceY,
          SizedBox(
            height: context.kHeight / 2.12,
            child: SingleChildScrollView(
              child: DataTable(
                  columnSpacing: context.kWidth / 12,
                  columns: const [
                    DataColumn(label: Text('IMAGE')),
                    DataColumn(label: Text('ITEM NAME')),
                    DataColumn(label: Text('COLOR(SIZE)')),
                    DataColumn(label: Text('QUANTITY')),
                    DataColumn(label: Text('PRICE')),
                    DataColumn(label: Text('REMARKS')),
                  ],
                  // rows: const [],
                  rows: order.items!.map((e) {
                    return DataRow(cells: [
                      DataCell(
                          e.productPictures == null || e.productPictures == []
                              ? const SizedBox.shrink()
                              : Padding(
                                  padding: 8.padAll,
                                  child: Image.network(
                                    e.productPictures!.first.url!,
                                    width: 40,
                                    height: 40,
                                    fit: BoxFit.fill,
                                  ),
                                )),
                      DataCell(Text(e.productName.toString())),
                      DataCell(Text(
                          '${e.productVariantColor}(${e.productVariantSize})')),
                      DataCell(Text(e.itemQuantity.toString())),
                      DataCell(Text(((e.productPrice ??
                              0 * num.parse(e.itemQuantity.toString()))
                          .toStringAsFixed(2)))),
                      DataCell(Text(e.remarks ?? '')),
                    ]);
                  }).toList()),
            ),
          ),
          8.spaceY,
          Text(
            'Details',
            style: CHIStyles.xlSemiBoldStyle,
          ),
          8.spaceY,
          Row(
            children: [
              Expanded(
                  child: detailRow(
                      title: 'Order Date',
                      value: Helpers.formatDateTime(order.createdAt ?? ""))),
              Expanded(
                  child: detailRow(
                      title: 'Phone', value: order.customerPhoneNumber!)),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: detailRow(
                    title: 'Payment Method', value: 'Cash On Delivery'),
              ),
              Expanded(
                child: detailRow(
                    title: 'Shipping Address',
                    value: order.customerAddress!.street!),
              ),
            ],
          ),
          8.spaceY,
          Row(children: [
            Expanded(
              child: detailRow(
                  title: 'Delivery Charges',
                  value: 'RS ${order.deliveryCharges!.toStringAsFixed(2)}',
                  isTotal: true),
            ),
            Expanded(
              child: detailRow(
                  title: 'Total',
                  value:
                      'RS ${(onGetTotal(order.items!) + order.deliveryCharges!).toStringAsFixed(2)}',
                  isTotal: true),
            ),
          ]),
          20.spaceY,
        ],
      ),
    );
  }

  Widget detailRow(
      {required String title, required String value, bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: isTotal
                ? CHIStyles.mdBoldStyle
                : CHIStyles.mdNormalStyle.copyWith(color: Colors.grey),
          ),
          20.spaceX,
          Text(value, style: CHIStyles.mdBoldStyle),
        ],
      ),
    );
  }
}

num onGetTotal(List<OrderItem> items) {
  num total = 0;
  for (int i = 0; i < items.length; i++) {
    total += items[i].productPrice! * items[i].itemQuantity!;
  }
  return total;
}
