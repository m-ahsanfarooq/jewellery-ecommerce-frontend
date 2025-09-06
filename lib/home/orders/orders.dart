class OrderList {
  int? totalRecords;
  int? pages;
  List<Order>? records;

  OrderList({this.totalRecords, this.pages, this.records});

  OrderList.fromJson(Map<String, dynamic> json) {
    totalRecords = json['totalRecords'];
    pages = json['pages'];
    if (json['records'] != null) {
      records = <Order>[];
      json['records'].forEach((v) {
        records!.add(Order.fromJson(v));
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

class Order {
  String? orderId;
  String? orderStatus;
  String? customerPhoneNumber;
  String? customerName;
  num? deliveryCharges;
  CustomerAddress? customerAddress;
  List<OrderItem>? items;
  String? createdAt;

  Order(
      {this.orderId,
      this.deliveryCharges,
      this.orderStatus,
      this.customerPhoneNumber,
      this.customerName,
      this.customerAddress,
      this.items,
      this.createdAt});

  Order.fromJson(Map<String, dynamic> json) {
    orderId = json['orderId'];
    deliveryCharges = json['delivery_charges'];
    orderStatus = json['orderStatus'];
    customerPhoneNumber = json['customer_phone_number'];
    customerName = json['customer_name'];
    customerAddress = json['customer_address'] != null
        ? CustomerAddress.fromJson(json['customer_address'])
        : null;
    if (json['items'] != null) {
      items = <OrderItem>[];
      json['items'].forEach((v) {
        items!.add(OrderItem.fromJson(v));
      });
    }
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['orderId'] = orderId;
    data['delivery_charges'] = deliveryCharges;
    data['orderStatus'] = orderStatus;
    data['customer_phone_number'] = customerPhoneNumber;
    data['customer_name'] = customerName;
    if (customerAddress != null) {
      data['customer_address'] = customerAddress!.toJson();
    }
    if (items != null) {
      data['items'] = items!.map((v) => v.toJson()).toList();
    }
    data['createdAt'] = createdAt;
    return data;
  }
}

class CustomerAddress {
  String? id;
  String? street;
  String? city;
  String? country;

  CustomerAddress({this.id, this.street, this.city, this.country});

  CustomerAddress.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    street = json['street'];
    city = json['city'];
    country = json['country'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['street'] = street;
    data['city'] = city;
    data['country'] = country;
    return data;
  }
}

class OrderItem {
  String? productName;
  String? productDescription;
  int? productPrice;
  List<ProductPictures>? productPictures;
  int? itemQuantity;
  String? productVariantSize;
  String? productVariantColor;
  String? remarks;

  OrderItem(
      {this.productName,
      this.productDescription,
      this.productPrice,
      this.productPictures,
      this.itemQuantity,
      this.productVariantSize,
      this.productVariantColor,
      this.remarks});

  OrderItem.fromJson(Map<String, dynamic> json) {
    productName = json['productName'];
    productDescription = json['productDescription'];
    productPrice = json['productPrice'];
    if (json['productPictures'] != null) {
      productPictures = <ProductPictures>[];
      json['productPictures'].forEach((v) {
        productPictures!.add(ProductPictures.fromJson(v));
      });
    }
    itemQuantity = json['itemQuantity'];
    productVariantSize = json['productVariantSize'];
    productVariantColor = json['productVariantColor'];
    remarks = json['remarks'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['productName'] = productName;
    data['productDescription'] = productDescription;
    data['productPrice'] = productPrice;
    if (productPictures != null) {
      data['productPictures'] =
          productPictures!.map((v) => v.toJson()).toList();
    }
    data['itemQuantity'] = itemQuantity;
    data['productVariantSize'] = productVariantSize;
    data['productVariantColor'] = productVariantColor;
    data['remarks'] = remarks;
    return data;
  }
}

class ProductPictures {
  String? id;
  String? filename;
  String? path;
  String? mimetype;
  String? url;
  String? productId;

  ProductPictures(
      {this.id,
      this.filename,
      this.path,
      this.mimetype,
      this.url,
      this.productId});

  ProductPictures.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    filename = json['filename'];
    path = json['path'];
    mimetype = json['mimetype'];
    url = json['url'];
    productId = json['productId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['filename'] = filename;
    data['path'] = path;
    data['mimetype'] = mimetype;
    data['url'] = url;
    data['productId'] = productId;
    return data;
  }
}
