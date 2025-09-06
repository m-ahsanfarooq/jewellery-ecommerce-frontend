import 'package:ecommerce_frontend/home/products/comments/comments.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';

import '../../utils/helpers.dart';

List<DataColumnModel> commentsConfig() {
  return [
    DataColumnModel(key: 'data.content', columnName: 'COMMENT', sort: false),
    DataColumnModel(key: 'data.userName', columnName: 'USER NAME', sort: false),
    DataColumnModel(
        key: 'data.createdAt', columnName: 'DATE & TIME', sort: false),
  ];
}

List<List<DataSourceModel>> commentsDataSource(List<Comment> dataList) {
  List<List<DataSourceModel>> dList = [];
  for (int i = 0; i < dataList.length; i++) {
    Comment data = dataList[i];

    List<DataSourceModel> tempList = [
      DataSourceModel(columnName: 'COMMENT', value: data.content ?? ''),
      DataSourceModel(columnName: 'USER NAME', value: data.userName ?? ''),
      DataSourceModel(
          columnName: 'DATE & TIME',
          value: Helpers.formatDateTime(data.createdAt ?? '')),
    ];
    dList.add(tempList);
  }
  return dList;
}
