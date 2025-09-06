class DeliveryCityList {
  int? totalRecords;
  List<DeliveryCity>? records;

  DeliveryCityList({this.totalRecords, this.records});

  DeliveryCityList.fromJson(Map<String, dynamic> json) {
    totalRecords = json['totalRecords'];
    if (json['records'] != null) {
      records = <DeliveryCity>[];
      json['records'].forEach((v) {
        records!.add(DeliveryCity.fromJson(v));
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

class DeliveryCity {
  String? id;
  String? cityName;
  int? km;
  int? pricePerKm;

  DeliveryCity({this.id, this.cityName, this.km, this.pricePerKm});

  DeliveryCity.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    cityName = json['cityName'];
    km = json['km'];
    pricePerKm = json['pricePerKm'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['cityName'] = cityName;
    data['km'] = km;
    data['pricePerKm'] = pricePerKm;
    return data;
  }
}
