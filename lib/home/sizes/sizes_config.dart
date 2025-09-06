import 'package:ecommerce_frontend/home/sizes/sizes.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';

List<DataColumnModel> sizesConfig() {
  return [
    DataColumnModel(key: 'data.size', columnName: 'NAME'),
  ];
}

List<List<DataSourceModel>> sizesDataSource(List<ProductSize> dataList) {
  List<List<DataSourceModel>> dList = [];
  for (int i = 0; i < dataList.length; i++) {
    ProductSize data = dataList[i];

    List<DataSourceModel> tempList = [
      DataSourceModel(columnName: 'NAME', value: data.size ?? ''),
    ];
    dList.add(tempList);
  }
  return dList;
}
