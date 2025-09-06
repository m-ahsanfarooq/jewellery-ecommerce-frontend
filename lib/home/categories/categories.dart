class Categories {
  int? totalRecords;
  List<ProductCategory>? records;

  Categories({this.totalRecords, this.records});

  Categories.fromJson(Map<String, dynamic> json) {
    totalRecords = json['totalRecords'];
    if (json['records'] != null) {
      records = <ProductCategory>[];
      json['records'].forEach((v) {
        records!.add(ProductCategory.fromJson(v));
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

class ProductCategory {
  String? id;
  String? name;

  ProductCategory({this.id, this.name});

  ProductCategory.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    return data;
  }
}
