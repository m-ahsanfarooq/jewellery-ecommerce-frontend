import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';
import 'package:stacked/stacked.dart';

import 'colors.dart';
import 'colors_config.dart';
import 'colors_vm.dart';

class ColorsVU extends StackedView<ColorsVM> {
  const ColorsVU({super.key});

  @override
  Widget builder(BuildContext context, ColorsVM viewModel, Widget? child) {
    return GeneralTable<ProductColor>(
        fitToScreen: context.isLarge,
        viewModel: viewModel,
        onItemSelect: (selectedIndex, deselectedIndex) {
          viewModel.selectedIndex = selectedIndex;
          debugPrint(
              'selectedIndex: $selectedIndex ========== viewModel.selectedIndex: ${viewModel.selectedIndex} ============ deselectedIndex: $deselectedIndex');
        },
        onAddOrEditItem: (index) {
          onAddEditColor(context, viewModel, index);
        },
        actions: const [
          // TextButton(
          //     onPressed: () {
          //       debugPrint(
          //           'id: ${viewModel.colors[viewModel.selectedIndex!].id}');
          //       viewModel.onDeleteColor(
          //           viewModel.colors[viewModel.selectedIndex!].id);
          //     },
          //     child: Text(
          //       'Delete Color',
          //       style: CHIStyles.mdSemiBoldStyle.copyWith(color: Colors.red),
          //     ))
        ],
        webDataSource: colorsDataSource(viewModel.colors),
        mobileDataList: viewModel.duplicateColors,
        columns: colorsConfig(),
        webDataList: const [],
        title: 'Colors',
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
                              Text(viewModel.duplicateColors[i].color ?? '--')),
                      Text('${viewModel.duplicateColors[i].id}'),
                    ],
                  ),
                  Text('${viewModel.duplicateColors[i].id}'),
                ],
              ));
        });
  }

  @override
  ColorsVM viewModelBuilder(BuildContext context) {
    return ColorsVM(context);
  }

  Future<dynamic> onAddEditColor(
    BuildContext context,
    ColorsVM viewModel,
    int? i,
  ) {
    ProductColor? category;
    if (i != null) {
      category = viewModel.colors[i];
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
                                  '${category != null ? 'Update' : 'Create'} Color',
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
                                category != null ? category.color : '',
                            heading: 'Color',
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
                                  label: category != null ? 'Update' : 'Create',
                                  onTap: () {
                                    category == null
                                        ? viewModel.onSaveColor(null)
                                        : viewModel.onSaveColor(category.id);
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
