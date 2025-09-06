import 'package:ecommerce_frontend/home/products/products.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';

List<DataColumnModel> productsConfig() {
  return [
    DataColumnModel(key: 'data.name', columnName: 'PRODUCT', sort: false),
    DataColumnModel(
        key: 'data.categories.first.name', columnName: 'CATEGORY', sort: false),
    DataColumnModel(key: 'data.price', columnName: 'PRICE (RS)', sort: false),
    DataColumnModel(
        key: 'data.productVariants.first.stock',
        columnName: 'STOCK',
        sort: false),
    DataColumnModel(
        key: 'data.description', columnName: 'DESCRIPTION', sort: false),
  ];
}

List<List<DataSourceModel>> productsDataSource(List<Product> dataList) {
  List<List<DataSourceModel>> dList = [];
  for (int i = 0; i < dataList.length; i++) {
    Product data = dataList[i];

    List<DataSourceModel> tempList = [
      DataSourceModel(columnName: 'PRODUCT', value: data.name ?? ''),
      DataSourceModel(
          columnName: 'CATEGORY', value: (data.categories != null && data.categories!.isNotEmpty)
    ? data.categories!.first.name
    : ''),//data.categories?.first.name ?? ''),
      DataSourceModel(columnName: 'PRICE (RS)', value: data.price ?? ''),
      DataSourceModel(
          columnName: 'STOCK',
          value: data.productVariants == null || data.productVariants!.isEmpty
              ? 'Out of stock'
              : totalStock(data.productVariants ?? [])),
      DataSourceModel(columnName: 'DESCRIPTION', value: data.description ?? ''),
    ];
    dList.add(tempList);
  }
  return dList;
}

num totalStock(List<ProductVariants> productVariants) {
  num stock = 0;
  for (int i = 0; i < productVariants.length; i++) {
    stock += productVariants[i].stock ?? 0;
  }
  return stock;
}
