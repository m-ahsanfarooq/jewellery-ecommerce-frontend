// ignore_for_file: constant_identifier_names
import 'package:flutter/material.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';

import 'orders.dart';

class OrdersVM extends TableViewModel {
  BuildContext context;
  int? selectedIndex;
  List<OrderStatus> orderStatuses = [
    OrderStatus(title: 'PROCESSING'),
    OrderStatus(title: 'SHIPPED'),
    OrderStatus(title: 'CONFIRMED'),
    OrderStatus(title: 'COMPLETED'),
    OrderStatus(title: 'CANCELLED'),
  ];
  OrderStatus? orderStatus;
  List<Order> orders = [];
  List<Order> duplicateOrders = [];
  OrdersVM(this.context);
  @override
  Future<void> fetchData() async {
    if (refresh) page = 1;
    if (loading) setBusy(true);
    final resp = await ApiClient.get<OrderList>(
        endpoint: 'order/list',
        request: {'page': page, 'per_page': perPage, 'search': search},
        fromJson: OrderList.fromJson);
    if (resp.status == 'Ok') {
      if (refresh) {
        orders.clear();
        duplicateOrders.clear();
        refresh = false;
      }
      totalRecords = resp.data?.totalRecords ?? 0;
      orders = resp.data?.records ?? [];
      if ((duplicateOrders.length / perPage).ceil() < page) {
        duplicateOrders.addAll(orders);
      } else {
        duplicateOrders.removeWhere((element) {
          final idx = duplicateOrders.indexOf(element);
          return idx >= page * perPage;
        });
      }
    } else {
      CHIDialogs.showErrorAlert(
        context,
        title: 'Error',
        message: resp.message!,
        onConfirm: () => Navigator.pop(context),
      );
    }
    setBusy(false);
  }

  onUpdateOrder() async {
    setBusy(true);
    final req = {'status': orderStatus?.title};
    final resp = await ApiClient.patch(
        endpoint: 'order/status/${orders[selectedIndex!].orderId}',
        request: req);
    if (resp.status == 'Ok') {
      Navigator.pop(context);
      fetchData();
    }
    setBusy(false);
  }
}

class OrderStatus extends UKDDModel {
  final String title;

  OrderStatus({required this.title});

  @override
  String getId() => '';

  @override
  String getTitle() => title;

  @override
  String toString() => 'TITLE: $title';
}
