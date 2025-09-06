import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';

import 'deliveryCities.dart';

class DeliveryCitiesVM extends TableViewModel {
  final formKey = GlobalKey<FormState>();
  int? selectedIndex;
  BuildContext context;
  List<DeliveryCity> deliveryCities = [];
  List<DeliveryCity> duplicateDeliveryCities = [];
  String? cityName;
  String? distance;
  String? ratePerKm;
  DeliveryCitiesVM(this.context);
  @override
  Future<void> fetchData() async {
    if (refresh) page = 1;
    if (loading) setBusy(true);
    final resp = await ApiClient.get<DeliveryCityList>(
        endpoint: 'delivery-city',
        request: {
          'search': search,
        },
        fromJson: DeliveryCityList.fromJson);
    if (resp.status == 'Ok') {
      if (refresh) {
        deliveryCities.clear();
        duplicateDeliveryCities.clear();
        refresh = false;
      }
      totalRecords = resp.data?.totalRecords ?? 0;
      deliveryCities = resp.data?.records ?? [];
      if ((duplicateDeliveryCities.length / perPage).ceil() < page) {
        duplicateDeliveryCities.addAll(deliveryCities);
      } else {
        duplicateDeliveryCities.removeWhere((element) {
          final idx = duplicateDeliveryCities.indexOf(element);
          return idx >= page * perPage;
        });
      }
    } else {
      CHIDialogs.showErrorAlert(
        context,
        title: 'Error',
        message: resp.message!,
        onConfirm: () => Navigator.pop(context),
      );
    }
    setBusy(false);
  }

  onSaveCityName(String? v) => cityName = v;
  onSaveDistance(String? v) => distance = v;
  onSaveRatePerKm(String? v) => ratePerKm = v;

  String? onValidateName(String? v) {
    if (!(v.existAndNotEmpty)) {
      return 'Field is mandatory';
    }
    return null;
  }

  // String? onValidateDistance(String? v) {
  //   if (!(v.existAndNotEmpty)) {
  //     return 'Field is mandatory';
  //   }
  //   return null;
  // }

  String? onValidateRatePerKm(String? v) {
    if (!(v.existAndNotEmpty)) {
      return 'Field is mandatory';
    }
    return null;
  }

  onSaveCity(String? id) async {
    if (formKey.currentState!.validate()) {
      setBusy(true);
      formKey.currentState!.save();
      final req = {
        "cityName": cityName,
        // "km": num.parse(distance ?? ''),
        "pricePerKm": num.parse(ratePerKm ?? '')
      };
      final resp = id == null
          ? await ApiClient.post(endpoint: 'delivery-city', request: req)
          : await ApiClient.patch(endpoint: 'delivery-city/$id', request: req);
      if (resp.status == 'Ok') {
        Navigator.pop(context);
        fetchData();
      } else {
        CHIDialogs.showErrorAlert(
          context,
          title: 'Error',
          message: resp.message!,
          onConfirm: () => Navigator.pop(context),
        );
      }
      setBusy(false);
    }
  }

  // onDeleteDeliveryCity(int? id) async {
  //   final resp = await ApiClient.delete(endpoint: 'delivery-city/$id');
  //   if (resp.status == 'Ok') {
  //     fetchData();
  //   } else {
  //     CHIDialogs.showErrorAlert(
  //       context,
  //       title: 'Error',
  //       message: resp.message!,
  //       onConfirm: () => Navigator.pop(context),
  //     );
  //   }
  // }
}
