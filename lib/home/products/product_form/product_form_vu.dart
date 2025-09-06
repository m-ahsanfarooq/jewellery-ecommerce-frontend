import 'package:ecommerce_frontend/home/products/product_detail/size_stock_row.dart';
import 'package:ecommerce_frontend/home/products/product_form/product_form_vm.dart';
import 'package:ecommerce_frontend/home/utils/helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';
import 'package:stacked/stacked.dart';

import '../products.dart';

class ProductFormVU extends StackedView<ProductFormVM> {
  const ProductFormVU({super.key, this.product});
  final Product? product;

  @override
  Widget builder(BuildContext context, ProductFormVM viewModel, Widget? child) {
    return SingleChildScrollView(
      child: Form(
        key: viewModel.formKey,
        child: CHICard(
          padding: 20.padX,
          color: Colors.grey[900],
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // if (viewModel.isBusy) LinearProgressIndicator(),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Add product',
                      style: CHIStyles.lgBoldStyle,
                    ),
                  ),
                  IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(
                        Icons.close,
                        color: Colors.grey,
                      )),
                ],
              ),
              const Divider(
                color: Colors.grey,
              ),
              16.spaceY,
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: CHITextField(
                      autoFocus: true,
                      initialValue: product != null ? product?.name : '',
                      heading: 'Name',
                      fillColor: const Color.fromRGBO(55, 65, 81, 1),
                      mandatory: true,
                      validator: viewModel.onValidateName,
                      onSaved: viewModel.onSaveName,
                    ),
                  ),
                  16.spaceX,
                  dropDownWidget(
                    title: 'Category',
                    dropdown: UKDropdown<CategoryModel>(
                        enableInitials: false,
                        fillColor: const Color.fromRGBO(55, 65, 81, 1),
                        config: MultiSelectEnumConfig<CategoryModel>(
                            selectedIds: viewModel.selectedCategories.map((e) {
                              return e.id.toString();
                            }).toList(),
                            title: 'Category',
                            items: viewModel.categories,
                            onGetItems:
                                (selectedItems, addedItems, deSelectedItems) {
                              debugPrint(
                                  'selectedItems:$selectedItems  addedItems:$addedItems  selectedItems:$deSelectedItems');
                              viewModel.onSaveCategory(selectedItems);
                            })),
                  ),
                  16.spaceX,
                  Expanded(
                    child: CHITextField(
                      initialValue:
                          product != null ? product?.price.toString() : '',
                      heading: 'Price(RS)',
                      fillColor: const Color.fromRGBO(55, 65, 81, 1),
                      mandatory: true,
                      validator: viewModel.onValidatePrice,
                      onSaved: viewModel.onSavePrice,
                      inputFormat: [FilteringTextInputFormatter.digitsOnly],
                    ),
                  ),
                ],
              ),
              16.spaceY,
              uploadProductVariantRow(context, viewModel, product),
              16.spaceY,
              if (viewModel.selectedSizes.isNotEmpty)
                SizedBox(
                  height: 60,
                  child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: viewModel.selectedSizes.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: 12.padX,
                          child: Chip(
                              label: SizeStockRow(
                                  size: viewModel.selectedSizes[index].title,
                                  stock: viewModel.selectedSizes[index].stock)),
                        );
                      }),
                ),
              16.spaceY,
              uploadMediaRow(viewModel),
              16.spaceY,
              CHIAddressField(
                initialValue: product != null ? product?.description : '',
                heading: 'Description',
                mandatory: true,
                fillColor: const Color.fromRGBO(55, 65, 81, 1),
                onSaved: viewModel.onSaveDescription,
                validator: viewModel.onValidateDescription,
              ),
              8.spaceY,
              const Divider(
                color: Colors.grey,
              ),
              8.spaceY,
              Align(
                alignment: Alignment.centerRight,
                child: SizedBox(
                  width: 200,
                  child: CHIButton(
                    loading: viewModel.isBusy,
                    label: 'Publish',
                    onTap: () {
                      if (viewModel.selectedCategories.isEmpty ||
                          viewModel.selectedColor == null ||
                          viewModel.selectedSizes.isEmpty) {
                        CHIDialogs.showWarningAlert(
                          context,
                          title: 'Field Empty',
                          message: 'Please fill all the fields.',
                          onConfirm: () {
                            Navigator.pop(context);
                          },
                        );

                        return;
                      }
                      if (product != null) {
                        viewModel.onCreateProduct();
                      } else {
                        viewModel.onUploadMedia();
                      }
                    },
                  ),
                ),
              ),
              16.spaceY,
            ],
          ),
        ),
      ),
    );
  }

  @override
  ProductFormVM viewModelBuilder(BuildContext context) {
    return ProductFormVM(context, product);
  }

  Widget uploadProductVariantRow(
      BuildContext context, ProductFormVM viewModel, Product? product) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        dropDownWidget(
          title: 'Color',
          dropdown: UKDropdown<ColorModel>(
              enableInitials: false,
              fillColor: const Color.fromRGBO(55, 65, 81, 1),
              config: SingleSelectEnumConfig<ColorModel>(
                  selectedItem: viewModel.selectedColor,
                  title: 'Color',
                  items: viewModel.colors,
                  onSelect: (selected) {
                    viewModel.onSaveColors(selected);
                  })),
        ),
        16.spaceX,
        dropDownWidget(
          title: 'Size',
          dropdown: UKDropdown<SizeModel>(
              enableInitials: false,
              fillColor: const Color.fromRGBO(55, 65, 81, 1),
              config: MultiSelectEnumConfig<SizeModel>(
                  selectedIds: viewModel.selectedSizes.map((e) {
                    return e.id.toString();
                  }).toList(),
                  title: 'Size',
                  items: viewModel.sizes,
                  onGetItems: (selectedItems, addedItems, deSelectedItems) {
                    viewModel.onSaveSizes(selectedItems);
                  })),
        ),
        16.spaceX,
        dropDownWidget(
            title: '',
            isMandatory: false,
            dropdown: CHIButton(
                onTap: () {
                  if (viewModel.selectedSizes.isEmpty) {
                    CHIDialogs.showWarningAlert(
                      context,
                      title: 'No Selected Sizes',
                      message: 'Please select sizes befor adding stock',
                      onConfirm: () {
                        Navigator.pop(context);
                      },
                    );
                  } else {
                    onAddStock(context, viewModel);
                  }
                },
                label: 'Add Stock'))
      ],
    );
  }

  Widget uploadMediaRow(ProductFormVM viewModel) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Upload Images',
                style: CHIStyles.smNormalStyle,
              ),
              8.spaceY,
              Helpers.filePicker(
                  title: viewModel.imageFiles == null
                      ? 'Select Files'
                      : 'Files Selected',
                  onTap: () {
                    viewModel.pickImages();
                  }),
            ],
          ),
        ),
        16.spaceX,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Upload Video',
                style: CHIStyles.smNormalStyle,
              ),
              8.spaceY,
              Helpers.filePicker(
                  title: viewModel.videoFile == null
                      ? 'Select Video'
                      : 'Video Selected',
                  onTap: () {
                    viewModel.pickVideo();
                  }),
            ],
          ),
        ),
      ],
    );
  }

  Expanded dropDownWidget(
      {required String title,
      required Widget dropdown,
      bool isMandatory = true}) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text.rich(
              TextSpan(
                text: title,
                style: CHIStyles.smNormalStyle,
                children: [
                  if (isMandatory)
                    TextSpan(
                      text: "*",
                      style:
                          CHIStyles.smNormalStyle.copyWith(color: Colors.red),
                    )
                ],
              ),
            ),
          ),
          dropdown
        ],
      ),
    );
  }

  onAddStock(BuildContext context, ProductFormVM viewModel) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          child: SingleChildScrollView(
            child: Form(
              key: viewModel.stockFormKey,
              child: Padding(
                padding: 20.padAll,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (viewModel.selectedSizes.isNotEmpty)
                      ...viewModel.selectedSizes.map((e) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12.0),
                          child: SizedBox(
                            width: context.kWidth / 2.5,
                            child: CHITextField(
                              inputFormat: [
                                FilteringTextInputFormatter.digitsOnly
                              ],
                              fillColor: const Color.fromRGBO(55, 65, 81, 1),
                              heading: e.title,
                              initialValue: e.stock,
                              onSaved: (p0) {
                                e.stock = p0 ?? '0';
                              },
                            ),
                          ),
                        );
                      }),
                    if (viewModel.selectedSizes.isEmpty)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: Text('No sizes selected.', style: TextStyle(color: Colors.red)),
                      ),
                    16.spaceY,
                    SizedBox(
                      width: context.kWidth / 2.5,
                      child: CHIButton(
                        label: 'Save & CLose',
                        onTap: () {
                          viewModel.stockFormKey.currentState?.save();
                          viewModel.notifyListeners();
                          Navigator.pop(context);
                        },
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
