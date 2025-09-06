import 'package:ecommerce_frontend/home/admins/admins.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';

List<DataColumnModel> adminsConfig() {
  return [
    DataColumnModel(key: 'data.name', columnName: 'NAME'),
    DataColumnModel(key: 'data.email', columnName: 'EMAIL'),
    DataColumnModel(key: 'data.phone_number', columnName: 'PHONE'),
  ];
}

List<List<DataSourceModel>> adminsDataSource(List<Admin> dataList) {
  List<List<DataSourceModel>> dList = [];
  for (int i = 0; i < dataList.length; i++) {
    Admin data = dataList[i];

    List<DataSourceModel> tempList = [
      DataSourceModel(columnName: 'NAME', value: data.name ?? ''),
      DataSourceModel(columnName: 'EMAIL', value: data.email ?? ''),
      DataSourceModel(columnName: 'PHONE', value: data.phoneNumber ?? ''),
    ];
    dList.add(tempList);
  }
  return dList;
}
