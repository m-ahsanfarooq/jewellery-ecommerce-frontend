// ignore_for_file: depend_on_referenced_packages, use_build_context_synchronously, avoid_web_libraries_in_flutter
import 'package:flutter/material.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';

import 'products.dart';

class ProductsVM extends TableViewModel {
  BuildContext context;
  int? selectedIndex;

  List<Product> products = [];
  List<Product> duplicateproducts = [];
  ProductsVM(this.context);

  // Future<void> pickImageFiles({required bool isVideo}) async {
  //   html.FileUploadInputElement uploadInput = html.FileUploadInputElement();

  //   if (isVideo) {
  //     uploadInput.accept = 'video/*';
  //   } else {
  //     uploadInput.accept = 'image/*';
  //     uploadInput.multiple = true; // Allow multiple file selection for images
  //   }
  //   uploadInput.click();
  //   uploadInput.onChange.listen((e) {
  //     final files = uploadInput.files;
  //     if (files?.isEmpty ?? true) return;
  //     if (isVideo) {
  //       videoFiles = files!.first;
  //       debugPrint(videoFiles.toString());
  //     } else {
  //       imageFiles = files!;
  //     }
  //   });
  // }

  @override
  Future<void> fetchData() async {
    if (refresh) page = 1;
    if (loading) setBusy(true);
    final resp = await ApiClient.get<ProductList>(
        endpoint: 'product',
        request: {'page': page, 'per_page': perPage, 'search': search},
        fromJson: ProductList.fromJson);
    if (resp.status == 'Ok') {
      if (refresh) {
        products.clear();
        duplicateproducts.clear();
        refresh = false;
      }
      totalRecords = resp.data?.totalRecords ?? 0;
      products = resp.data?.records ?? [];
      if ((duplicateproducts.length / perPage).ceil() < page) {
        duplicateproducts.addAll(products);
      } else {
        duplicateproducts.removeWhere((element) {
          final idx = duplicateproducts.indexOf(element);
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

  onDeleteProduct(BuildContext context, Product product) async {
    final resp = await ApiClient.patch(
        endpoint: 'product/${product.id}', request: {"isDeleted": true});
    if (resp.status == 'Ok') {
      fetchData();
    } else {
      CHIDialogs.showErrorAlert(
        context,
        title: 'Error',
        message: resp.message!,
        onConfirm: () => Navigator.pop(context),
      );
    }
  }
}
