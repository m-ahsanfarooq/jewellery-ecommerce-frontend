class ProductColorList {
  int? totalRecords;
  List<ProductColor>? records;

  ProductColorList({this.totalRecords, this.records});

  ProductColorList.fromJson(Map<String, dynamic> json) {
    totalRecords = json['totalRecords'];
    if (json['records'] != null) {
      records = <ProductColor>[];
      json['records'].forEach((v) {
        records!.add(ProductColor.fromJson(v));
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

class ProductColor {
  String? id;
  String? color;

  ProductColor({this.id, this.color});

  ProductColor.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    color = json['color'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['color'] = color;
    return data;
  }
}
