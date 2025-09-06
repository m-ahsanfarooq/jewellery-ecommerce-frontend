import 'dart:ui';

import 'package:ecommerce_frontend/home/sizes/sizes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';
import 'package:stacked/stacked.dart';

import 'sizes_config.dart';
import 'sizes_vm.dart';

class SizesVU extends StackedView<SizesVM> {
  const SizesVU({super.key});

  @override
  Widget builder(BuildContext context, SizesVM viewModel, Widget? child) {
    return GeneralTable<ProductSize>(
        fitToScreen: context.isLarge,
        viewModel: viewModel,
        onItemSelect: (selectedIndex, deselectedIndex) {
          viewModel.selectedIndex = selectedIndex;
          debugPrint(
              'selectedIndex: $selectedIndex ========== viewModel.selectedIndex: ${viewModel.selectedIndex} ============ deselectedIndex: $deselectedIndex');
        },
        onAddOrEditItem: (index) {
          onAddEditSize(context, viewModel, index);
        },
        // actions: const [
        // TextButton(
        //     onPressed: () {
        //       debugPrint(
        //           'id: ${viewModel.sizes[viewModel.selectedIndex!].id}');
        //       viewModel
        //           .onDeleteSize(viewModel.sizes[viewModel.selectedIndex!].id);
        //     },
        //     child: Text(
        //       'Delete Size',
        //       style: CHIStyles.mdSemiBoldStyle.copyWith(color: Colors.red),
        //     ))
        // ],
        webDataSource: sizesDataSource(viewModel.sizes),
        mobileDataList: viewModel.duplicateSizes,
        columns: sizesConfig(),
        webDataList: const [],
        title: 'Sizes',
        cellDesign: (i) {
          return CHICard(
              color: Colors.grey[900],
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                          child:
                              Text(viewModel.duplicateSizes[i].size ?? '--')),
                      Text('${viewModel.duplicateSizes[i].id}'),
                    ],
                  ),
                  Text('${viewModel.duplicateSizes[i].id}'),
                ],
              ));
        });
  }

  @override
  SizesVM viewModelBuilder(BuildContext context) {
    return SizesVM(context);
  }

  Future<dynamic> onAddEditSize(
    BuildContext context,
    SizesVM viewModel,
    int? i,
  ) {
    ProductSize? productSize;
    if (i != null) {
      productSize = viewModel.sizes[i];
    }
    return showDialog(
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
              child: SingleChildScrollView(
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
                                  '${productSize != null ? 'Update' : 'Create'} Size',
                                  style: CHIStyles.lgBoldStyle,
                                ),
                              ),
                              IconButton(
                                  onPressed: () {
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
                          CHITextField(
                            autoFocus: true,
                            initialValue:
                                productSize != null ? productSize.size : '',
                            heading: 'Size',
                            fillColor: const Color.fromRGBO(55, 65, 81, 1),
                            mandatory: true,
                            validator: viewModel.onValidateName,
                            onSaved: viewModel.onSaveName,
                            inputFormat: [
                              FilteringTextInputFormatter(RegExp("[a-zA-Z]"),
                                  allow: true),
                            ],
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
                                      productSize != null ? 'Update' : 'Create',
                                  onTap: () {
                                    productSize == null
                                        ? viewModel.onSaveSize(null)
                                        : viewModel.onSaveSize(productSize.id);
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
              ));
        });
  }
}
