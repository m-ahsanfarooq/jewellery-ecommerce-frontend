import 'package:ecommerce_frontend/home/delivery_cities/deliveryCities.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';

List<DataColumnModel> deliveryCitiesConfig() {
  return [
    DataColumnModel(key: 'data.cityName', columnName: 'CITY NAME'),
    // DataColumnModel(key: 'data.km', columnName: 'DISTANCE'),
    DataColumnModel(key: 'data.pricePerKm', columnName: 'DELIVERY FARE'),
  ];
}

List<List<DataSourceModel>> deliveryCitiesDataSource(
    List<DeliveryCity> dataList) {
  List<List<DataSourceModel>> dList = [];
  for (int i = 0; i < dataList.length; i++) {
    DeliveryCity data = dataList[i];

    List<DataSourceModel> tempList = [
      DataSourceModel(columnName: 'CITY NAME', value: data.cityName ?? ''),
      // DataSourceModel(columnName: 'DISTANCE', value: '${data.km ?? ''} KM'),
      DataSourceModel(
          columnName: 'DELIVERY FARE', value: 'RS ${data.pricePerKm}'),
    ];
    dList.add(tempList);
  }
  return dList;
}
