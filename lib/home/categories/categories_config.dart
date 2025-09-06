import 'package:chi_ui_kit/chi_ui_kit.dart';

import 'categories.dart';

List<DataColumnModel> categoriesConfig() {
  return [
    // DataColumnModel(key: 'data.id', columnName: 'ID'),
    DataColumnModel(key: 'data.name', columnName: 'NAME'),
  ];
}

List<List<DataSourceModel>> categoriesDataSource(
    List<ProductCategory> dataList) {
  List<List<DataSourceModel>> dList = [];
  for (int i = 0; i < dataList.length; i++) {
    ProductCategory data = dataList[i];

    List<DataSourceModel> tempList = [
      // DataSourceModel(columnName: 'ID', value: data.id ?? ''),
      DataSourceModel(columnName: 'NAME', value: data.name ?? ''),
    ];
    dList.add(tempList);
  }
  return dList;
}
