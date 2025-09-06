// ignore_for_file: avoid_web_libraries_in_flutter, depend_on_referenced_packages

import 'dart:convert';
import 'dart:html' as html;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';

import 'categories.dart';

class CategoriesVM extends TableViewModel {
  final formKey = GlobalKey<FormState>();
  html.File? imageFile;
  int? selectedIndex;
  BuildContext context;
  List<ProductCategory> categories = [];
  List<ProductCategory> duplicateCategories = [];
  String name = '';
  Map<String, dynamic>? mediaResponse;
  CategoriesVM(this.context);
  @override
  Future<void> fetchData() async {
    if (refresh) page = 1;
    if (loading) setBusy(true);
    final resp = await ApiClient.get<Categories>(
        endpoint: 'category',
        request: {
          'search': search,
        },
        fromJson: Categories.fromJson);
    if (resp.status == 'Ok') {
      if (refresh) {
        categories.clear();
        duplicateCategories.clear();
        refresh = false;
      }
      totalRecords = resp.data?.totalRecords ?? 0;
      categories = resp.data?.records ?? [];
      if ((duplicateCategories.length / perPage).ceil() < page) {
        duplicateCategories.addAll(categories);
      } else {
        duplicateCategories.removeWhere((element) {
          final idx = duplicateCategories.indexOf(element);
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

  onSaveName(String? v) => name = v!;

  String? onValidateName(String? v) {
    if (!(v.existAndNotEmpty)) {
      return 'Field is mandatory';
    }
    return null;
  }

  onUploadImage(String? id) async {
    if (imageFile == null) {
      CHIDialogs.showWarningAlert(
        context,
        title: 'Image Missing',
        message: 'Please pick Image.',
        onConfirm: () {
          Navigator.pop(context);
        },
      );
      return;
    } else {
      final reader = html.FileReader();
      reader.readAsArrayBuffer(imageFile!);

      reader.onLoadEnd.listen((event) async {
        if (reader.readyState != html.FileReader.DONE) return;

        final bytes = reader.result as Uint8List;

        var request = http.MultipartRequest(
          'POST',
          Uri.parse(kDebugMode
              ? 'http://10.8.150.185:3014/api/v1/picture'
              : 'https://ecommerce.cognitivehealthintl.com/api/v1/picture'),
        );

        request.files.add(
          http.MultipartFile.fromBytes(
            'file',
            bytes,
            filename: imageFile?.name,
            contentType: MediaType('image', 'jpeg'),
          ),
        );

        try {
          var response = await request.send();

          if (response.statusCode == 201) {
            mediaResponse = null;
            debugPrint('Image uploaded successfully');
            final responseString = await response.stream.bytesToString();
            mediaResponse = jsonDecode(responseString);

            debugPrint('mediaMapResponse for video $mediaResponse');
            onSaveCategory(id);
          } else {
            CHIDialogs.showErrorAlert(
              context,
              title: 'Error',
              message: 'Failed to upload Image',
              onConfirm: () => Navigator.pop(context),
            );
          }
        } catch (e) {
          debugPrint('Error uploading image $e');
          CHIDialogs.showErrorAlert(
            context,
            title: 'Error',
            message: 'Error in uploading image',
            onConfirm: () => Navigator.pop(context),
          );
        }
      });
    }
  }

  onSaveCategory(String? id) async {
    if (formKey.currentState!.validate()) {
      formKey.currentState!.save();
      setBusy(true);

      final req = {'name': name, if (id == null) 'file': mediaResponse};
      final resp = id == null
          ? await ApiClient.post(endpoint: 'category', request: req)
          : await ApiClient.patch(endpoint: 'category/$id', request: req);
      if (resp.status == 'Ok') {
        Navigator.pop(context);
        setBusy(false);
        fetchData();
      } else {
        setBusy(false);
        CHIDialogs.showErrorAlert(
          context,
          title: 'Error',
          message: resp.message!,
          onConfirm: () => Navigator.pop(context),
        );
      }
    }
  }

  Future<void> pickImage(Function(void Function()) setState) async {
    html.FileUploadInputElement uploadInput = html.FileUploadInputElement()
          ..accept = 'image/*'
        // ..multiple = true
        ;

    uploadInput.click();
    uploadInput.onChange.listen((e) {
      final files = uploadInput.files;
      if (files?.isEmpty ?? true) return;

      imageFile = files!.first;
      setState(() {});
      notifyListeners();
    });
  }

  // onDeleteCategory(int? id) async {
  //   final resp = await ApiClient.delete(endpoint: 'category/$id');
  //   if (resp.status == 'Ok') {
  //     // Navigator.pop(context);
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
