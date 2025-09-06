// ignore_for_file: avoid_web_libraries_in_flutter

import 'dart:convert';
import 'dart:html' as html;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';
import 'package:stacked/stacked.dart';

import '../../categories/categories.dart';
import '../../colors/colors.dart';
import '../../sizes/sizes.dart';
import '../products.dart';

class ProductFormVM extends BaseViewModel {
  BuildContext context;
  Product? product;
  final formKey = GlobalKey<FormState>();
  final stockFormKey = GlobalKey<FormState>();
  // final VideoUploader uploader = VideoUploader();
  List<html.File>? imageFiles;

  html.File? videoFile;
  MediaListResponse? mediaResponse;
  List<Map<String, dynamic>> mediaMapResponse = [];
  String name = '';
  String description = '';
  String price = '';
  String stock = '';

  List<ColorModel> colors = [];
  ColorModel? selectedColor;
  List<SizeModel> sizes = [];
  List<SizeModel> selectedSizes = [];
  List<CategoryModel> categories = [];
  List<CategoryModel> selectedCategories = [];

  ProductFormVM(this.context, this.product) {
    onGetColors();
  }

  void pickImages() {
    html.FileUploadInputElement uploadInput = html.FileUploadInputElement()
      ..accept = 'image/*'
      ..multiple = true;

    uploadInput.click();
    uploadInput.onChange.listen((e) {
      final files = uploadInput.files;
      if (files?.isEmpty ?? true) return;

      imageFiles = files!;
      notifyListeners();
    });
  }

  void pickVideo() {
    html.FileUploadInputElement uploadInput = html.FileUploadInputElement()
      ..accept = 'video/*';

    uploadInput.click();
    uploadInput.onChange.listen((e) {
      final files = uploadInput.files;
      if (files?.isEmpty ?? true) return;

      videoFile = files!.first;
      notifyListeners();
    });
  }

  void onGetColors() async {
    setBusy(true);
    final resp = await ApiClient.get<ProductColorList>(
        endpoint: 'colors', request: {}, fromJson: ProductColorList.fromJson);
    if (resp.status == 'Ok') {
      List<ProductColor> productColors = resp.data?.records ?? [];
      colors = productColors.map((e) {
        return ColorModel(title: e.color!, id: e.id!);
      }).toList();
      if (product != null) {
        selectedColor = colors.firstWhere((e) {
          return e.id == product?.productVariants?.first.color?.id;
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
    onGetSizes();
  }

  void onGetSizes() async {
    selectedSizes.clear();
    final resp = await ApiClient.get<ProductSizeList>(
        endpoint: 'sizes', request: {}, fromJson: ProductSizeList.fromJson);
    if (resp.status == 'Ok') {
      List<ProductSize> productColors = resp.data?.records ?? [];
      sizes = productColors.map((e) {
        return SizeModel(title: e.size!, id: e.id!);
      }).toList();
      if (product != null)
        for (int i = 0; i < product!.productVariants!.length; i++) {
          selectedSizes.add(SizeModel(
              title: product!.productVariants![i].size!.size!,
              id: product!.productVariants![i].size!.id!,
              stock: '${product!.productVariants![i].stock}'));
        }
    } else {
      CHIDialogs.showErrorAlert(
        context,
        title: 'Error',
        message: resp.message!,
        onConfirm: () => Navigator.pop(context),
      );
    }
    onGetCategories();
  }

  void onGetCategories() async {
    final resp = await ApiClient.get<Categories>(
        endpoint: 'category', request: {}, fromJson: Categories.fromJson);
    if (resp.status == 'Ok') {
      List<ProductCategory> categoriesRep = resp.data?.records ?? [];
      categories = categoriesRep.map((e) {
        return CategoryModel(title: e.name!, id: e.id!);
      }).toList();
      if (product != null) {
        selectedCategories.clear();
        for (int i = 0; i < product!.categories!.length; i++) {
          selectedCategories.add(CategoryModel(
            title: product!.categories![i].name!,
            id: product!.categories![i].id!,
          ));
        }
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

  onSaveDescription(String? v) => description = v!;

  onSaveColors(ColorModel? color) => selectedColor = color;

  onSavePrice(String? v) => price = v!;

  onSaveStock(String? v) => stock = v!;

  onSaveCategory(List<String> v) {
    selectedCategories = categories.where((cat) {
      return v.contains(cat.id.toString());
    }).toList();
  }

  onSaveSizes(List<String> v) {
    selectedSizes = sizes.where((size) {
      return v.contains(size.id.toString());
    }).toList();
    notifyListeners();
  }

  String? onValidateName(String? v) {
    if (!v.existAndNotEmpty) {
      return 'Field is mandatory';
    }
    return null;
  }

  String? onValidatePrice(String? v) {
    if (!v.existAndNotEmpty) {
      return 'Field is mandatory';
    }
    return null;
  }

  String? onValidateDescription(String? v) {
    if (!(v.existAndNotEmpty)) {
      return 'Field is mandatory';
    }
    return null;
  }

  String? onValidateStock(String? v) {
    if (!(v.existAndNotEmpty)) {
      return 'Field is mandatory';
    }
    return null;
  }

  String? onValidateCategory(String? v) {
    if (!(v.existAndNotEmpty)) {
      return 'Field is mandatory';
    }
    return null;
  }

  Future<void> onUploadMedia() async {
    if (formKey.currentState!.validate()) {
      formKey.currentState!.save();

      if (imageFiles == null || imageFiles!.isEmpty || videoFile == null) {
        CHIDialogs.showWarningAlert(
          context,
          title: 'Media Missing',
          message: 'Please pick media before publish',
          onConfirm: () {
            Navigator.pop(context);
          },
        );

        return;
      }
      setBusy(true);

      if (imageFiles != null) {
        mediaResponse = await uploadMultipleFiles(context, imageFiles ?? []);
      }
      if (videoFile != null) {
        await uploadFile(videoFile!, isVideo: true);
      }
    }
  }

  onCreateProduct() async {
    for (int i = 0; i < selectedSizes.length; i++) {
      if (selectedSizes[i].stock == '0') {
        setBusy(false);
        CHIDialogs.showWarningAlert(
          context,
          title: 'Stock is 0',
          message:
              'Please add stock for every size or just remove the size from Size field',
          onConfirm: () {
            Navigator.pop(context);
          },
        );
        return;
      }
    }

    debugPrint(
        'Name: $name\nCategory: $selectedCategories\nPrice: $price\nDesciption: $description\nStock: $stock\n "categoryId": ${selectedCategories.first.id},\n "colorId": ${selectedColor?.id},\n "sizeId": ${selectedSizes.first.id},');
    final req = {
      "name": name,
      "description": description,
      "price": num.parse(price),
      if (mediaResponse != null) "files": onAddMedia(),
      "productVariants": onAddVariants(),
      "categoryIds": onAddCatIds()
    };
    imageFiles = null;
    videoFile = null;
    final resp = product != null
        ? await ApiClient.patch(
            endpoint: 'product/${product?.id}', request: req)
        : await ApiClient.post(endpoint: 'product', request: req);
    if (resp.status == 'Ok') {
      setBusy(false);
      mediaResponse = null;
      mediaMapResponse.clear();
      selectedCategories.clear();
      selectedColor = null;
      selectedSizes.clear();
      Navigator.pop(context, 1);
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

  uploadFile(html.File file, {required bool isVideo}) async {
    final reader = html.FileReader();
    reader.readAsArrayBuffer(file);

    reader.onLoadEnd.listen((event) async {
      if (reader.readyState != html.FileReader.DONE) return;

      final bytes = reader.result as Uint8List;

      var request = http.MultipartRequest(
        'POST',
        Uri.parse(isVideo
            ? kDebugMode
                ? 'http://10.8.150.185:3014/api/v1/videos'
                : 'https://ecommerce.cognitivehealthintl.com/api/v1/videos'
            : kDebugMode
                ? 'http://10.8.150.185:3014/api/v1/picture'
                : 'https://ecommerce.cognitivehealthintl.com/api/v1/picture'),
      );
      request.headers['Authorization'] =
          'Bearer ${ApiClient.instance.authToken}';
      request.files.add(
        http.MultipartFile.fromBytes(
          'file',
          bytes,
          filename: file.name,
          contentType:
              isVideo ? MediaType('video', 'mp4') : MediaType('image', 'jpeg'),
        ),
      );

      try {
        var response = await request.send();

        if (response.statusCode == 201) {
          mediaMapResponse.clear();
          debugPrint('Video uploaded successfully');
          final responseString = await response.stream.bytesToString();
          mediaMapResponse.add(jsonDecode(responseString));

          debugPrint('mediaMapResponse for video $mediaMapResponse');
          onCreateProduct();
        } else {
          setBusy(false);
          Utils.showErrorSnack(context, 'Failed to upload Video');
        }
      } catch (e) {
        setBusy(false);
        Utils.showErrorSnack(context, e.toString());
      }
    });
  }

  List<Map<String, dynamic>> onAddVariants() {
    List<Map<String, dynamic>> selectedVariants = [];
    for (int i = 0; i < selectedSizes.length; i++) {
      selectedVariants.add({
        "sizeId": selectedSizes[i].id,
        "colorId": selectedColor?.id,
        "stock": selectedSizes[i].stock
      });
    }
    return selectedVariants;
  }

  List<String> onAddCatIds() {
    List<String> selectedCatIds = [];
    for (int i = 0; i < selectedCategories.length; i++) {
      selectedCatIds.add(selectedCategories[i].id);
    }
    return selectedCatIds;
  }

  List<Map<String, dynamic>> onAddMedia() {
    if (mediaResponse != null) {
      for (int i = 0; i < mediaResponse!.records!.length; i++) {
        mediaMapResponse.add(mediaResponse!.records![i].toJson());
      }
    }

    return mediaMapResponse;
  }

  Future<MediaListResponse?> uploadMultipleFiles(
    BuildContext context,
    List<html.File> files,
  ) async {
    var request = http.MultipartRequest(
      'POST',
      Uri.parse(kDebugMode
          ? 'http://10.8.150.185:3014/api/v1/picture/many'
          : 'https://ecommerce.cognitivehealthintl.com/api/v1/picture/many'), // Replace with your API endpoint for multiple files
    );

    for (var file in files) {
      final reader = html.FileReader();
      reader.readAsArrayBuffer(file);

      await reader.onLoadEnd.first;

      final bytes = reader.result as Uint8List;

      request.files.add(
        http.MultipartFile.fromBytes(
          'files',
          bytes,
          filename: file.name,
          contentType: MediaType('image', 'jpeg'),
        ),
      );
    }
    request.headers['Authorization'] = 'Bearer ${ApiClient.instance.authToken}';

    try {
      var response = await request.send();

      if (response.statusCode == 201) {
        debugPrint('Images uploaded successfully');
        final responseString = await response.stream.bytesToString();

        return MediaListResponse.fromJson(jsonDecode(responseString));
      } else {
        setBusy(false);
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('Failed to Pictures')));
      }
    } catch (e) {
      setBusy(false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error uploading Picture: $e')));
    }
    return null;
  }
}
