import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';

import 'colors.dart';

class ColorsVM extends TableViewModel {
  final formKey = GlobalKey<FormState>();
  int? selectedIndex;
  BuildContext context;
  List<ProductColor> colors = [];
  List<ProductColor> duplicateColors = [];
  String name = '';
  ColorsVM(this.context);
  @override
  Future<void> fetchData() async {
    if (refresh) page = 1;
    if (loading) setBusy(true);
    final resp = await ApiClient.get<ProductColorList>(
        endpoint: 'colors',
        // request: {
        // 'search': search,
        // },
        fromJson: ProductColorList.fromJson);
    if (resp.status == 'Ok') {
      if (refresh) {
        colors.clear();
        duplicateColors.clear();
        refresh = false;
      }
      totalRecords = resp.data?.totalRecords ?? 0;
      colors = resp.data?.records ?? [];
      if ((duplicateColors.length / perPage).ceil() < page) {
        duplicateColors.addAll(colors);
      } else {
        duplicateColors.removeWhere((element) {
          final idx = duplicateColors.indexOf(element);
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

  onSaveName(String? v) {
    name = v!;
  }

  String? onValidateName(String? v) {
    if (!(v.existAndNotEmpty)) {
      return 'Field is mandatory';
    }
    return null;
  }

  onSaveColor(String? id) async {
    if (formKey.currentState!.validate()) {
      setBusy(true);
      formKey.currentState!.save();
      final req = {'color': name};
      final resp = id == null
          ? await ApiClient.post(endpoint: 'colors', request: req)
          : await ApiClient.patch(endpoint: 'colors/$id', request: req);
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

  // onDeleteColor(int? id) async {
  //   final resp = await ApiClient.delete(endpoint: 'colors/$id');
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
