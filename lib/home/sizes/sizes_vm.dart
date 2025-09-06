import 'package:ecommerce_frontend/home/sizes/sizes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';

class SizesVM extends TableViewModel {
  final formKey = GlobalKey<FormState>();
  int? selectedIndex;
  BuildContext context;
  List<ProductSize> sizes = [];
  List<ProductSize> duplicateSizes = [];
  String name = '';
  SizesVM(this.context);
  @override
  Future<void> fetchData() async {
    if (refresh) page = 1;
    if (loading) setBusy(true);
    final resp = await ApiClient.get<ProductSizeList>(
        endpoint: 'sizes',
        request: {
          // 'page': page,
          // 'per_page': perPage,
          'search': search,
        },
        fromJson: ProductSizeList.fromJson);
    if (resp.status == 'Ok') {
      if (refresh) {
        sizes.clear();
        duplicateSizes.clear();
        refresh = false;
      }
      totalRecords = resp.data?.totalRecords ?? 0;
      sizes = resp.data?.records ?? [];
      if ((duplicateSizes.length / perPage).ceil() < page) {
        duplicateSizes.addAll(sizes);
      } else {
        duplicateSizes.removeWhere((element) {
          final idx = duplicateSizes.indexOf(element);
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

  onSaveName(String? v) => name = v!.toUpperCase();

  String? onValidateName(String? v) {
    if (!(v.existAndNotEmpty)) {
      return 'Field is mandatory';
    }
    return null;
  }

  onSaveSize(String? id) async {
    if (formKey.currentState!.validate()) {
      setBusy(true);
      formKey.currentState!.save();
      final req = {'size': name};
      final resp = id == null
          ? await ApiClient.post(endpoint: 'sizes', request: req)
          : await ApiClient.patch(endpoint: 'sizes/$id', request: req);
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

  // onDeleteSize(int? id) async {
  //   final resp = await ApiClient.delete(endpoint: 'sizes/$id');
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
