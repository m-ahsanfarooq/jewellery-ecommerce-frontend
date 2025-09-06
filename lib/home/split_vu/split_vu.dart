import 'package:flutter/material.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';
import 'package:stacked/stacked.dart';

import 'split_vm.dart';

class SplitVU extends StackedView<SplitVM> {
  final List<CHISplit> menuList;
  const SplitVU({super.key, required this.menuList});

  @override
  Widget builder(BuildContext context, SplitVM viewModel, Widget? child) {
    return Scaffold(
      body: context.isMobile || context.isWebSmall
          ? _mobileView(context)
          : _webView(context, viewModel),
    );
  }

  Widget _mobileView(BuildContext context) {
    return ListView(
      children: menuList
          .map(
            (menu) => CHICard(
              onTap: () => CHIRouter.push(context, menu.page),
              margin: 4.padAll,
              width: double.infinity,
              child: Text(menu.title),
            ),
          )
          .toList(),
    );
  }

  Widget _webView(BuildContext context, SplitVM viewModel) {
    return Row(
      children: [
        CHICard(
          color: const Color(0xff1F2A37),
          padding: 4.padAll,
          width: 300,
          child: ListView(
            children: menuList.map((menu) {
              final index = menuList.indexOf(menu);
              return CHICard(
                color: menu.title == menuList[viewModel.selectedIndex].title
                    ? context.appTheme.primaryColor
                    : Colors.transparent,
                margin: 4.padAll,
                // border: Border.all(
                //     color: context.themeExtension?.borderColor ??
                //         const Color(0xFF000000)),
                child: Row(
                  children: [
                    Icon(
                      menu.icon,
                      size: 24,
                    ),
                    8.spaceX,
                    Text(
                      menu.title,
                      style: CHIStyles.mdMediumStyle,
                    ),
                  ],
                ),
                onTap: () => viewModel.onIndexChanged(index),
              );
            }).toList(),
          ),
        ),
        Expanded(child: menuList[viewModel.selectedIndex].page)
      ],
    );
  }

  @override
  SplitVM viewModelBuilder(BuildContext context) => SplitVM();
}
