class AdminList {
  int? totalRecords;
  int? pages;
  List<Admin>? records;

  AdminList({this.totalRecords, this.pages, this.records});

  AdminList.fromJson(Map<String, dynamic> json) {
    totalRecords = json['totalRecords'];
    pages = json['pages'];
    if (json['records'] != null) {
      records = <Admin>[];
      json['records'].forEach((v) {
        records!.add(Admin.fromJson(v));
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

class Admin {
  String? id;
  String? email;
  Address? address;
  String? phoneNumber;
  String? name;
  String? role;
  String? createdAt;
  String? updatedAt;

  Admin(
      {this.id,
      this.email,
      this.address,
      this.phoneNumber,
      this.name,
      this.role,
      this.createdAt,
      this.updatedAt});

  Admin.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    email = json['email'];
    address =
        json['address'] != null ? Address.fromJson(json['address']) : null;
    phoneNumber = json['phone_number'];
    name = json['name'];
    role = json['role'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['email'] = email;
    if (address != null) {
      data['address'] = address!.toJson();
    }
    data['phone_number'] = phoneNumber;
    data['name'] = name;
    data['role'] = role;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}

class Address {
  int? id;
  String? street;
  String? city;
  String? country;

  Address({this.id, this.street, this.city, this.country});

  Address.fromJson(Map<String, dynamic> json) {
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
