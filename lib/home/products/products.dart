import 'package:chi_ui_kit/chi_ui_kit.dart';

import '../categories/categories.dart';
import '../colors/colors.dart';
import '../sizes/sizes.dart';

class ProductList {
  int? totalRecords;
  int? pages;
  List<Product>? records;

  ProductList({this.totalRecords, this.pages, this.records});

  ProductList.fromJson(Map<String, dynamic> json) {
    totalRecords = json['totalRecords'];
    pages = json['pages'];
    if (json['records'] != null) {
      records = <Product>[];
      json['records'].forEach((v) {
        records!.add(Product.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['totalRecords'] = totalRecords;
    data['pages'] = pages;
    if (records != null) {
      data['records'] = records!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Product {
  String? id;
  String? name;
  String? description;
  num? price;
  String? createdAt;
  String? updatedAt;
  List<ProductCategory>? categories;
  int? quantity;
  List<Media>? videos;
  List<Media>? pictures;
  List<ProductVariants>? productVariants;
  bool? isLiked;

  Product(
      {this.id,
      this.name,
      this.description,
      this.price,
      this.createdAt,
      this.updatedAt,
      this.categories,
      this.videos,
      this.pictures,
      this.productVariants,
      this.isLiked});

  Product.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    price = json['price'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    if (json['categories'] != null) {
      categories = <ProductCategory>[];
      json['categories'].forEach((v) {
        categories!.add(ProductCategory.fromJson(v));
      });
    }
    if (json['videos'] != null) {
      videos = <Media>[];
      json['videos'].forEach((v) {
        videos!.add(Media.fromJson(v));
      });
    }
    if (json['pictures'] != null) {
      pictures = <Media>[];
      json['pictures'].forEach((v) {
        pictures!.add(Media.fromJson(v));
      });
    }
    if (json['productVariants'] != null) {
      productVariants = <ProductVariants>[];
      json['productVariants'].forEach((v) {
        productVariants!.add(ProductVariants.fromJson(v));
      });
    }
    isLiked = json['isLiked'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['description'] = description;
    data['price'] = price;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    if (videos != null) {
      data['videos'] = videos!.map((v) => v.toJson()).toList();
    }
    if (pictures != null) {
      data['pictures'] = pictures!.map((v) => v.toJson()).toList();
    }
    if (categories != null) {
      data['categories'] = categories!.map((v) => v.toJson()).toList();
    }
    if (productVariants != null) {
      data['productVariants'] =
          productVariants!.map((v) => v.toJson()).toList();
    }
    data['isLiked'] = isLiked;
    return data;
  }
}

class Media {
  String? id;
  String? filename;
  String? path;
  String? mimetype;
  String? productId;
  String? url;

  Media(
      {this.id,
      this.filename,
      this.path,
      this.mimetype,
      this.productId,
      this.url});

  Media.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    filename = json['filename'];
    path = json['path'];
    mimetype = json['mimetype'];
    productId = json['productId'];
    url = json['url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['filename'] = filename;
    data['path'] = path;
    data['mimetype'] = mimetype;
    data['productId'] = productId;
    data['url'] = url;
    return data;
  }
}

class ProductVariants {
  String? id;
  String? productId;
  int? stock;
  ProductColor? color;
  ProductSize? size;

  ProductVariants({this.id, this.productId, this.stock, this.color, this.size});

  ProductVariants.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    productId = json['productId'];
    stock = json['stock'];
    color = json['color'] != null ? ProductColor.fromJson(json['color']) : null;
    size = json['size'] != null ? ProductSize.fromJson(json['size']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['productId'] = productId;
    data['stock'] = stock;
    if (color != null) {
      data['color'] = color!.toJson();
    }
    if (size != null) {
      data['size'] = size!.toJson();
    }
    return data;
  }
}

class ColorModel extends UKDDModel {
  final String title;
  final String id;

  ColorModel({required this.title, required this.id});

  @override
  String getId() => '$id';

  @override
  String getTitle() => title;

  @override
  String toString() => 'TITLE: $title\nID: $id';
}

class SizeModel extends UKDDModel {
  final String title;
  final String id;
  String stock;

  SizeModel({required this.title, required this.id, this.stock = '0'});

  @override
  String getId() => '$id';

  @override
  String getTitle() => title;

  @override
  String toString() => 'TITLE: $title\nID: $id';
}

class CategoryModel extends UKDDModel {
  final String title;
  final String id;

  CategoryModel({required this.title, required this.id});

  @override
  String getId() => '$id';

  @override
  String getTitle() => title;

  @override
  String toString() => 'TITLE: $title\nID: $id';
}

class MediaListResponse {
  List<MediaResponse>? records;

  MediaListResponse({this.records});

  MediaListResponse.fromJson(Map<String, dynamic> json) {
    if (json['records'] != null) {
      records = <MediaResponse>[];
      json['records'].forEach((v) {
        records!.add(MediaResponse.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (records != null) {
      data['records'] = records!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class MediaResponse {
  String? filename;
  String? path;
  String? mimetype;

  MediaResponse({this.filename, this.path, this.mimetype});

  MediaResponse.fromJson(Map<String, dynamic> json) {
    filename = json['filename'];
    path = json['path'];
    mimetype = json['mimetype'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['filename'] = filename;
    data['path'] = path;
    data['mimetype'] = mimetype;
    return data;
  }
}
