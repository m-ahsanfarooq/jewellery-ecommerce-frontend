import 'package:chi_ui_kit/chi_ui_kit.dart';

import 'colors.dart';

List<DataColumnModel> colorsConfig() {
  return [
    // DataColumnModel(key: 'data.id', columnName: 'ID'),
    DataColumnModel(key: 'data.color', columnName: 'NAME'),
  ];
}

List<List<DataSourceModel>> colorsDataSource(List<ProductColor> dataList) {
  List<List<DataSourceModel>> dList = [];
  for (int i = 0; i < dataList.length; i++) {
    ProductColor data = dataList[i];

    List<DataSourceModel> tempList = [
      // DataSourceModel(columnName: 'ID', value: data.id ?? ''),
      DataSourceModel(columnName: 'NAME', value: data.color ?? ''),
    ];
    dList.add(tempList);
  }
  return dList;
}
