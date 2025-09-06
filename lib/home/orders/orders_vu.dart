import 'dart:ui';

import 'package:ecommerce_frontend/home/orders/orders_config.dart';
import 'package:flutter/material.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';
import 'package:stacked/stacked.dart';

import '../utils/helpers.dart';
import 'order_detail/order_detail_vu.dart';
import 'orders.dart';
import 'orders_vm.dart';

class OrdersVU extends StackedView<OrdersVM> {
  const OrdersVU({super.key});

  @override
  Widget builder(BuildContext context, OrdersVM viewModel, Widget? child) {
    return GeneralTable<Order>(
        fitToScreen: context.isLarge,
        viewModel: viewModel,
        onItemSelect: (selectedIndex, deSelectedIndex) {
          viewModel.selectedIndex = selectedIndex;
        },
        actions: [
          TextButton(
              onPressed: () {
                viewModel.orderStatus = OrderStatus(
                    title: viewModel
                        .orders[viewModel.selectedIndex!].orderStatus!);
                onUpdateOrderStatus(
                    context, viewModel, viewModel.selectedIndex);
              },
              child: Text(
                'Update Status',
                style: CHIStyles.mdSemiBoldStyle,
              )),
          TextButton(
            onPressed: () {
              onViewDetails(
                  context, viewModel.orders[viewModel.selectedIndex!]);
            },
            child: Text(
              'View Details',
              style: CHIStyles.mdSemiBoldStyle,
            ),
          )
        ],
        webDataSource: ordersDataSource(viewModel.orders),
        mobileDataList: viewModel.duplicateOrders,
        columns: ordersConfig(),
        webDataList: const [],
        title: 'Orders',
        cellDesign: (i) {
          return CHICard(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                      child: Text(
                          '${viewModel.duplicateOrders[i].items?.length}')),
                  Text('${viewModel.duplicateOrders[i].orderStatus}'),
                ],
              ),
              Text(Helpers.formatDateTime(
                  viewModel.duplicateOrders[i].createdAt ?? '')),
            ],
          ));
        });
  }

  @override
  OrdersVM viewModelBuilder(BuildContext context) {
    return OrdersVM(context);
  }

  Future<dynamic> onUpdateOrderStatus(
    BuildContext context,
    OrdersVM viewModel,
    int? index,
  ) {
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
                child: StatefulBuilder(builder: (context, setState) {
                  return BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
                    child: CHICard(
                      color: Colors.grey[900],
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Update Status',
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
                          16.spaceY,
                          Row(
                            children: [
                              const Expanded(child: Text('Select Status')),
                              UKDropdown<OrderStatus>(
                                  enableInitials: false,
                                  fillColor:
                                      const Color.fromRGBO(55, 65, 81, 1),
                                  config: SingleSelectEnumConfig<OrderStatus>(
                                    selectedItem: viewModel.orderStatus,
                                    title: 'Select status',
                                    items: viewModel.orderStatuses,
                                    onSelect: (orderStatus) {
                                      setState(() {
                                        viewModel.orderStatus = orderStatus;
                                      });
                                    },
                                  )),
                            ],
                          ),
                          if (viewModel.orderStatus == null)
                            Text(
                              'Please Select a status',
                              style: CHIStyles.xsSemiBoldStyle
                                  .copyWith(color: Colors.red),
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
                                  label: 'Update',
                                  onTap: viewModel.orderStatus == null
                                      ? null
                                      : () {
                                          viewModel.onUpdateOrder();
                                        },
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                }),
              ));
        });
  }
}

Future<dynamic> onViewDetails(BuildContext context, Order order) {
  return showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          child: OrderDetailVU(
            order: order,
          ),
        );
      });
}
