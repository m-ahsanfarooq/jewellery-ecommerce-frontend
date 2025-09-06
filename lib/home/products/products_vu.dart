import 'dart:ui';

import 'package:ecommerce_frontend/home/products/comments/comments_vu.dart';
import 'package:ecommerce_frontend/home/products/product_form/product_form_vu.dart';
import 'package:ecommerce_frontend/home/products/products.dart';
import 'package:ecommerce_frontend/home/products/products_config.dart';
import 'package:ecommerce_frontend/home/products/products_vm.dart';
import 'package:flutter/material.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';
import 'package:stacked/stacked.dart';

import 'product_detail/product_detail_vu.dart';

class ProductsVU extends StackedView<ProductsVM> {
  const ProductsVU({super.key});

  @override
  Widget builder(BuildContext context, ProductsVM viewModel, Widget? child) {
    return GeneralTable<Product>(
        fitToScreen: context.isLarge,
        viewModel: viewModel,
        onItemSelect: (selectedIndex, deSelectedIndex) {
          viewModel.selectedIndex = selectedIndex;
        },
        onAddOrEditItem: (p0) {
          if (p0 != null) {
            CHIDialogs.showWarningAlert(
              context,
              title: 'Attention',
              message: 'Can\'t Edit Product\nDelete instead.',
              onConfirm: () => Navigator.pop(context),
            );
            // onAddEditProduct(context, viewModel, viewModel.products[p0])
            //     .then((v) {
            //   if (v != null) {
            //     viewModel.fetchData();
            //   }
            // });
          } else {
            onAddEditProduct(context, viewModel, null).then((v) {
              if (v != null) {
                viewModel.fetchData();
              }
            });
          }
        },
        actions: [
          TextButton(
              onPressed: () {
                viewModel.onDeleteProduct(
                    context, viewModel.products[viewModel.selectedIndex!]);
              },
              child: Text(
                'Delete Product',
                style: CHIStyles.mdSemiBoldStyle.copyWith(color: Colors.red),
              )),
          TextButton(
              onPressed: () {
                onViewDetails(
                    context, viewModel.products[viewModel.selectedIndex!]);
              },
              child: Text(
                'View Details',
                style: CHIStyles.mdSemiBoldStyle,
              )),
          TextButton(
              onPressed: () {
                onViewDetails(
                    context, viewModel.products[viewModel.selectedIndex!],
                    isCommentView: true);
              },
              child: Text(
                'View Comments',
                style: CHIStyles.mdSemiBoldStyle,
              )),
        ],
        webDataSource: productsDataSource(viewModel.products),
        mobileDataList: viewModel.duplicateproducts,
        columns: productsConfig(),
        webDataList: const [],
        title: 'Products',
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
                              viewModel.duplicateproducts[i].name ?? '--')),
                      Text('${viewModel.duplicateproducts[i].price}'),
                    ],
                  ),
                  Text('${viewModel.duplicateproducts[i].description}'),
                ],
              ));
        });
  }

  @override
  ProductsVM viewModelBuilder(BuildContext context) {
    return ProductsVM(context);
  }

  Future<dynamic> onViewDetails(BuildContext context, Product product,
      {bool isCommentView = false}) {
    return showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            clipBehavior: Clip.antiAlias,
            child: isCommentView
                ? CommentsVU(productId: product.id!)
                : ProductDetailVU(
                    product: product,
                  ),
          );
        });
  }

  Future<dynamic> onAddEditProduct(
      BuildContext context, ProductsVM viewModel, Product? product) {
    return showDialog(
        context: context,
        builder: (context) {
          return Dialog(
              // alignment: Alignment.center,
              insetPadding: EdgeInsets.symmetric(
                  horizontal: context.isMedium
                      ? 160
                      : context.isWebSmall
                          ? 140
                          : 320,
                  vertical: 60),
              child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 0, sigmaY: 0),
                  child: ProductFormVU(
                    product: product,
                  )));
        });
  }
}
