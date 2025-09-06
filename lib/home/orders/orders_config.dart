import 'package:ecommerce_frontend/home/orders/orders.dart';
import 'package:ecommerce_frontend/home/utils/helpers.dart';
import 'package:flutter/material.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';

List<DataColumnModel> ordersConfig() {
  return [
    DataColumnModel(
        key: 'data.customerName', columnName: 'CUSTOMER', sort: false),
    DataColumnModel(
        key: 'data.customerPhoneNumber', columnName: 'PHONE NO', sort: false),
    DataColumnModel(
        key: 'data.customerAddress.city', columnName: 'CITY', sort: false),
    DataColumnModel(
        key: 'data.createdAt', columnName: 'DATE & TIME', sort: false),
    DataColumnModel(key: 'data.orderStatus', columnName: 'STATUS', sort: false),
  ];
}

List<List<DataSourceModel>> ordersDataSource(List<Order> dataList) {
  List<List<DataSourceModel>> dList = [];
  for (int i = 0; i < dataList.length; i++) {
    Order data = dataList[i];

    List<DataSourceModel> tempList = [
      DataSourceModel(columnName: 'CUSTOMER', value: data.customerName),
      DataSourceModel(columnName: 'PHONE NO', value: data.customerPhoneNumber),
      DataSourceModel(columnName: 'CITY', value: data.customerAddress?.city),
      DataSourceModel(
          columnName: 'CreatedAt',
          value: Helpers.formatDateTime(data.createdAt ?? '')),
      DataSourceModel(
          columnName: 'STATUS',
          value: Container(
              margin: 8.padAll,
              padding: 4.padAll,
              decoration: BoxDecoration(
                  color: Helpers.getStatusColors(data.orderStatus ?? '')[1],
                  borderRadius: BorderRadius.circular(8)),
              child: Center(
                  child: Text(
                data.orderStatus ?? '',
                style: TextStyle(
                    color: Helpers.getStatusColors(data.orderStatus ?? '')[0]),
              )))),
    ];
    dList.add(tempList);
  }
  return dList;
}
