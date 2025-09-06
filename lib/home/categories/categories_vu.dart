import 'dart:ui';

import 'package:ecommerce_frontend/home/utils/helpers.dart';
import 'package:flutter/material.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';
import 'package:stacked/stacked.dart';

import 'categories.dart';
import 'categories_config.dart';
import 'catgories_vm.dart';

class CategoriesVU extends StackedView<CategoriesVM> {
  const CategoriesVU({super.key});

  @override
  Widget builder(BuildContext context, CategoriesVM viewModel, Widget? child) {
    return GeneralTable<ProductCategory>(
        fitToScreen: context.isLarge,
        viewModel: viewModel,
        onItemSelect: (selectedIndex, deselectedIndex) {
          viewModel.selectedIndex = selectedIndex;
          debugPrint(
              'selectedIndex: $selectedIndex ========== viewModel.selectedIndex: ${viewModel.selectedIndex} ============ deselectedIndex: $deselectedIndex');
        },
        onAddOrEditItem: (index) {
          onAddEditCategory(context, viewModel, index);
        },
        // actions: [
        //   TextButton(
        //       onPressed: () {
        //         debugPrint(
        //             'id: ${viewModel.categories[viewModel.selectedIndex!].id}');
        //         viewModel.onDeleteCategory(
        //             viewModel.categories[viewModel.selectedIndex!].id);
        //       },
        //       child: Text(
        //         'Delete Category',
        //         style: CHIStyles.mdSemiBoldStyle.copyWith(color: Colors.red),
        //       ))
        // ],
        webDataSource: categoriesDataSource(viewModel.categories),
        mobileDataList: viewModel.duplicateCategories,
        columns: categoriesConfig(),
        webDataList: const [],
        title: 'Categories',
        cellDesign: (i) {
          return CHICard(
              color: Colors.grey[900],
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                          child: Text(
                              viewModel.duplicateCategories[i].name ?? '--')),
                      Text('${viewModel.duplicateCategories[i].name}'),
                    ],
                  ),
                  Text('${viewModel.duplicateCategories[i].id}'),
                ],
              ));
        });
  }

  @override
  CategoriesVM viewModelBuilder(BuildContext context) {
    return CategoriesVM(context);
  }

  Future<dynamic> onAddEditCategory(
    BuildContext context,
    CategoriesVM viewModel,
    int? i,
  ) {
    ProductCategory? category;
    if (i != null) {
      category = viewModel.categories[i];
    }
    return showDialog(
        barrierDismissible: false,
        context: context,
        builder: (context) {
          return Dialog(
              insetPadding: EdgeInsets.symmetric(
                  horizontal: context.isMedium
                      ? 160
                      : context.isWebSmall
                          ? 140
                          : 320,
                  vertical: 60),
              child: StatefulBuilder(builder: (context, setState) {
                return SingleChildScrollView(
                  child: Form(
                    key: viewModel.formKey,
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
                      child: CHICard(
                        color: Colors.grey[900],
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    '${category != null ? 'Update' : 'Create'} Category',
                                    style: CHIStyles.lgBoldStyle,
                                  ),
                                ),
                                IconButton(
                                    onPressed: () {
                                      viewModel.imageFile = null;
                                      Navigator.pop(context);
                                    },
                                    icon: const Icon(
                                      Icons.close,
                                      color: Colors.red,
                                    )),
                              ],
                            ),
                            const Divider(
                              color: Colors.grey,
                            ),
                            if (category == null) ...[
                              16.spaceY,
                              Helpers.filePicker(
                                title: viewModel.imageFile == null
                                    ? 'Pick an image'
                                    : 'Image Selected',
                                onTap: () async {
                                  await viewModel.pickImage(setState);
                                },
                              ),
                            ],
                            16.spaceY,
                            CHITextField(
                              initialValue:
                                  category != null ? category.name : '',
                              heading: 'Name',
                              fillColor: const Color.fromRGBO(55, 65, 81, 1),
                              mandatory: true,
                              validator: viewModel.onValidateName,
                              onSaved: viewModel.onSaveName,
                            ),
                            16.spaceY,
                            const Divider(
                              color: Colors.grey,
                            ),
                            16.spaceY,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                SizedBox(
                                  width: 100,
                                  child: CHIButton(
                                    backgroundColor: Colors.red,
                                    label: 'Cancel',
                                    onTap: () {
                                      viewModel.imageFile = null;
                                      Navigator.pop(context);
                                    },
                                  ),
                                ),
                                12.spaceX,
                                SizedBox(
                                  width: 100,
                                  child: CHIButton(
                                    loading: viewModel.isBusy,
                                    label:
                                        category != null ? 'Update' : 'Create',
                                    onTap: () {
                                      category == null
                                          ? viewModel.onUploadImage(null)
                                          : viewModel
                                              .onSaveCategory(category.id);
                                    },
                                  ),
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }));
        });
  }
}
