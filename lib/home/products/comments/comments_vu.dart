import 'package:ecommerce_frontend/home/products/comments/comments_vm.dart';
import 'package:flutter/material.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';
import 'package:stacked/stacked.dart';

import 'comments.dart';
import 'comments_config.dart';

class CommentsVU extends StackedView<CommentsVM> {
  const CommentsVU({super.key, required this.productId});
  final String productId;

  @override
  Widget builder(BuildContext context, CommentsVM viewModel, Widget? child) {
    return Column(
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: Padding(
            padding: 8.padAll,
            child: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(
                  Icons.close,
                  color: Colors.grey,
                )),
          ),
        ),
        Expanded(
          child: GeneralTable<Comment>(
            tablePadding: 16.padX,
            fitToScreen: context.isLarge,
            viewModel: viewModel,
            onItemSelect: (selectedIndex, deSelectedIndex) {
              viewModel.selectedIndex = selectedIndex;
            },
            actions: [
              TextButton(
                  onPressed: () {
                    viewModel.onDeleteComment(
                        viewModel.comments[viewModel.selectedIndex!].id);
                  },
                  child: Text(
                    'Delete Comment',
                    style: CHIStyles.mdSemiBoldStyle,
                  ))
            ],
            webDataSource: commentsDataSource(viewModel.comments),
            mobileDataList: viewModel.duplicatecomments,
            columns: commentsConfig(),
            webDataList: const [],
            title: 'Products',
            cellDesign: (int i) {
              return const Text('data');
            },
          ),
        ),
      ],
    );
  }

  @override
  CommentsVM viewModelBuilder(BuildContext context) {
    return CommentsVM(context, productId);
  }
}
