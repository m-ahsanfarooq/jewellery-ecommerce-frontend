import 'dart:ui';

import 'package:ecommerce_frontend/home/admins/admins.dart';
import 'package:flutter/material.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';
import 'package:stacked/stacked.dart';

import 'admins_config.dart';
import 'admins_vm.dart';

class AdminsVU extends StackedView<AdminsVM> {
  const AdminsVU({super.key});

  @override
  Widget builder(BuildContext context, AdminsVM viewModel, Widget? child) {
    return GeneralTable<Admin>(
        fitToScreen: context.isLarge,
        viewModel: viewModel,
        onItemSelect: (selectedIndex, deselectedIndex) {
          viewModel.selectedIndex = selectedIndex;
          debugPrint(
              'selectedIndex: $selectedIndex ========== viewModel.selectedIndex: ${viewModel.selectedIndex} ============ deselectedIndex: $deselectedIndex');
        },
        onAddOrEditItem: (index) {
          onAddEditAdmin(context, viewModel, index);
        },
        actions: [
          TextButton(
              onPressed: () {
                onAddEditAdmin(context, viewModel, viewModel.selectedIndex,
                    changePassword: true);
              },
              child: Text(
                'Change Password',
                style: CHIStyles.mdSemiBoldStyle,
              ))
        ],
        webDataSource: adminsDataSource(viewModel.admins),
        mobileDataList: viewModel.duplicateAdmins,
        columns: adminsConfig(),
        webDataList: const [],
        title: 'Admins',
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
                              Text(viewModel.duplicateAdmins[i].name ?? '--')),
                      Text('${viewModel.duplicateAdmins[i].email}'),
                    ],
                  ),
                  Text('${viewModel.duplicateAdmins[i].role}'),
                ],
              ));
        });
  }

  @override
  AdminsVM viewModelBuilder(BuildContext context) {
    return AdminsVM(context);
  }

  Future<dynamic> onAddEditAdmin(
      BuildContext context, AdminsVM viewModel, int? i,
      {bool changePassword = false}) {
    Admin? admin;
    if (i != null) {
      admin = viewModel.admins[i];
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
                                  '${admin != null ? 'Update' : 'Create'} ${changePassword ? 'Password' : 'Admin'}',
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
                          // 16.spaceY,
                          // CHIFilePicker(
                          //     color: const Color.fromRGBO(55, 65, 81, 1),
                          //     onGetFile: (files) {
                          //       debugPrint('=============== ${files[0].name}');
                          //     }),
                          16.spaceY,
                          if (!changePassword) ...[
                            CHITextField(
                              autoFocus: true,
                              initialValue: admin != null ? admin.name : '',
                              heading: 'Name',
                              fillColor: const Color.fromRGBO(55, 65, 81, 1),
                              mandatory: true,
                              validator: viewModel.onValidateName,
                              onSaved: viewModel.onSaveName,
                            ),
                            16.spaceY,
                            CHITextField(
                              readOnly: admin != null,
                              initialValue:
                                  admin != null ? admin.phoneNumber : '',
                              heading: 'Phone No.',
                              fillColor: const Color.fromRGBO(55, 65, 81, 1),
                              mandatory: true,
                              validator: viewModel.onValidatePhone,
                              onSaved: viewModel.onSavePhone,
                            ),
                            16.spaceY,
                            CHITextField(
                              initialValue: admin != null ? admin.email : '',
                              heading: 'Email',
                              fillColor: const Color.fromRGBO(55, 65, 81, 1),
                              mandatory: true,
                              validator: viewModel.onValidateEmail,
                              onSaved: viewModel.onSaveEmail,
                            ),
                          ],
                          if (admin == null || changePassword) ...[
                            16.spaceY,
                            CHITextField(
                              heading: 'Password',
                              fillColor: const Color.fromRGBO(55, 65, 81, 1),
                              mandatory: true,
                              validator: viewModel.onValidatePassword,
                              onSaved: viewModel.onSavePassword,
                              onChanged: viewModel.onSavePassword,
                            ),
                            16.spaceY,
                            CHITextField(
                              heading: 'Confirm Password',
                              fillColor: const Color.fromRGBO(55, 65, 81, 1),
                              validator: viewModel.onValidateConfirmPassword,
                            ),
                          ],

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
                                  label: admin != null ? 'Update' : 'Create',
                                  onTap: () {
                                    changePassword
                                        ? viewModel.onCreateAdmin(admin?.id,
                                            changePassword: changePassword)
                                        : viewModel.onCreateAdmin(admin?.id);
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
