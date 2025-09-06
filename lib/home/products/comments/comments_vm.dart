import 'package:chi_ui_kit/chi_ui_kit.dart';
import 'package:ecommerce_frontend/home/products/comments/comments.dart';
import 'package:flutter/material.dart';


class CommentsVM extends TableViewModel {
  List<Comment> comments = [];
  List<Comment> duplicatecomments = [];
  String productId;
  BuildContext context;
  int? selectedIndex;

  CommentsVM(this.context, this.productId);
  @override
  Future<void> fetchData() async {
    if (refresh) page = 1;
    if (loading) setBusy(true);
    final resp = await ApiClient.get<CommentList>(
        endpoint: 'comment',
        request: {'search': search, 'productId': productId},
        fromJson: CommentList.fromJson);
    if (resp.status == 'Ok') {
      if (refresh) {
        comments.clear();
        duplicatecomments.clear();
        refresh = false;
      }
      totalRecords = resp.data?.records?.length ?? 0;
      comments = resp.data?.records ?? [];

      if ((duplicatecomments.length / perPage).ceil() < page) {
        duplicatecomments.addAll(comments);
      } else {
        duplicatecomments.removeWhere((element) {
          final idx = duplicatecomments.indexOf(element);
          return idx >= page * perPage;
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
    setBusy(false);
  }

  onDeleteComment(String? commentId) async {
    final resp = await ApiClient.delete(endpoint: 'comment/$commentId');
    if (resp.status == 'Ok') {
      fetchData();
    } else {
      CHIDialogs.showErrorAlert(
        context,
        title: 'Error',
        message: resp.message!,
        onConfirm: () => Navigator.pop(context),
      );
    }
  }
}
