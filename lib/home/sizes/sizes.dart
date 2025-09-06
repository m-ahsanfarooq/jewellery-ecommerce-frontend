class ProductSizeList {
  int? totalRecords;
  List<ProductSize>? records;

  ProductSizeList({this.totalRecords, this.records});

  ProductSizeList.fromJson(Map<String, dynamic> json) {
    totalRecords = json['totalRecords'];
    if (json['records'] != null) {
      records = <ProductSize>[];
      json['records'].forEach((v) {
        records!.add(ProductSize.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['totalRecords'] = totalRecords;
    if (records != null) {
      data['records'] = records!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ProductSize {
  String? id;
  String? size;

  ProductSize({this.id, this.size});

  ProductSize.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    size = json['size'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['size'] = size;
    return data;
  }
}
