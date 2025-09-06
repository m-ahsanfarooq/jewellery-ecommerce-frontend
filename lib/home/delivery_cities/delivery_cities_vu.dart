import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';
import 'package:stacked/stacked.dart';

import 'deliveryCities.dart';
import 'delivery_cities_config.dart';
import 'delivery_cities_vm.dart';

class DeliveryCitiesVU extends StackedView<DeliveryCitiesVM> {
  const DeliveryCitiesVU({super.key});

  @override
  Widget builder(
      BuildContext context, DeliveryCitiesVM viewModel, Widget? child) {
    return GeneralTable<DeliveryCity>(
        fitToScreen: context.isLarge,
        viewModel: viewModel,
        onItemSelect: (selectedIndex, deselectedIndex) {
          viewModel.selectedIndex = selectedIndex;
          debugPrint(
              'selectedIndex: $selectedIndex ========== viewModel.selectedIndex: ${viewModel.selectedIndex} ============ deselectedIndex: $deselectedIndex');
        },
        onAddOrEditItem: (index) {
          onAddEditDeliveryCity(context, viewModel, index);
        },
        // actions: [
        //   TextButton(
        //       onPressed: () {
        //         debugPrint(
        //             'id: ${viewModel.deliveryCities[viewModel.selectedIndex!].id}');
        //         viewModel.onDeleteDeliveryCity(
        //             viewModel.deliveryCities[viewModel.selectedIndex!].id);
        //       },
        //       child: Text(
        //         'Delete City',
        //         style: CHIStyles.mdSemiBoldStyle.copyWith(color: Colors.red),
        //       ))
        // ],
        webDataSource: deliveryCitiesDataSource(viewModel.deliveryCities),
        mobileDataList: viewModel.duplicateDeliveryCities,
        columns: deliveryCitiesConfig(),
        webDataList: const [],
        title: 'Delivery Cities',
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
                              viewModel.duplicateDeliveryCities[i].cityName ??
                                  '--')),
                      Text('${viewModel.duplicateDeliveryCities[i].km}'),
                    ],
                  ),
                  Text('${viewModel.duplicateDeliveryCities[i].pricePerKm}'),
                ],
              ));
        });
  }

  @override
  DeliveryCitiesVM viewModelBuilder(BuildContext context) {
    return DeliveryCitiesVM(context);
  }

  Future<dynamic> onAddEditDeliveryCity(
    BuildContext context,
    DeliveryCitiesVM viewModel,
    int? i,
  ) {
    DeliveryCity? deliveryCity;
    if (i != null) {
      deliveryCity = viewModel.deliveryCities[i];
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
                                  '${deliveryCity != null ? 'Update' : 'Add'} City',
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
                            initialValue: deliveryCity != null
                                ? deliveryCity.cityName
                                : '',
                            heading: 'City Name',
                            fillColor: const Color.fromRGBO(55, 65, 81, 1),
                            mandatory: true,
                            validator: viewModel.onValidateName,
                            onSaved: viewModel.onSaveCityName,
                          ),
                          16.spaceY,
                          // CHITextField(
                          //   initialValue: deliveryCity != null
                          //       ? deliveryCity.km.toString()
                          //       : '',
                          //   heading: 'Distance(KM)',
                          //   fillColor: const Color.fromRGBO(55, 65, 81, 1),
                          //   mandatory: true,
                          //   validator: viewModel.onValidateDistance,
                          //   onSaved: viewModel.onSaveDistance,
                          //   inputFormat: [
                          //     FilteringTextInputFormatter.allow(
                          //         RegExp(r'^\d*\.?\d{0,2}')),
                          //   ],
                          // ),
                          // 16.spaceY,
                          CHITextField(
                            initialValue: deliveryCity != null
                                ? deliveryCity.pricePerKm.toString()
                                : '',
                            heading: 'Delivery Fare',
                            fillColor: const Color.fromRGBO(55, 65, 81, 1),
                            mandatory: true,
                            validator: viewModel.onValidateRatePerKm,
                            onSaved: viewModel.onSaveRatePerKm,
                            inputFormat: [
                              FilteringTextInputFormatter.allow(
                                  RegExp(r'^\d*\.?\d{0,2}')),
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
                                  label: deliveryCity != null
                                      ? 'Update'
                                      : 'Create',
                                  onTap: () {
                                    deliveryCity == null
                                        ? viewModel.onSaveCity(null)
                                        : viewModel.onSaveCity(deliveryCity.id);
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
