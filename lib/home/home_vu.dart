import 'package:ecommerce_frontend/auth/login/login_vu.dart';
import 'package:ecommerce_frontend/home/admins/admins_vu.dart';
import 'package:ecommerce_frontend/home/categories/categories_vu.dart';
import 'package:ecommerce_frontend/home/colors/colors_vu.dart';
import 'package:ecommerce_frontend/home/delivery_cities/delivery_cities_vu.dart';
import 'package:ecommerce_frontend/home/home_vm.dart';
import 'package:ecommerce_frontend/home/orders/orders_vu.dart';
import 'package:ecommerce_frontend/home/products/products_vu.dart';
import 'package:ecommerce_frontend/home/sizes/sizes_vu.dart';
import 'package:ecommerce_frontend/home/split_vu/split_vm.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';
import 'package:stacked/stacked.dart';
import 'package:universal_html/html.dart';

import 'split_vu/split_vu.dart';

class HomeVU extends StackedView<HomeVM> {
  const HomeVU({super.key});

  @override
  Widget builder(BuildContext context, HomeVM viewModel, Widget? child) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xff1F2A37),
        leading: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Image.asset('assets/logo1.png'),
        ),
        actions: [
          IconButton(
              onPressed: () {
                ApiClient.instance.authToken = null;
                window.localStorage['auth_token'] = '';
                Router.neglect(context, () {
                  context.pop();
                });
                CHIRouter.popUntilHomeRoute(context, const LoginVU());
              },
              icon: const Icon(Icons.logout_rounded)),
        ],
      ),
      body: SplitVU(menuList: [
        CHISplit(
            'Products',
            Icons.donut_small_sharp,
            const Scaffold(
              body: ProductsVU(),
            )),
        CHISplit('Orders', Icons.shopping_bag_rounded,
            const Scaffold(body: OrdersVU())),
        CHISplit('Sizes', Icons.height, const Scaffold(body: SizesVU())),
        CHISplit('Colors', Icons.color_lens, const Scaffold(body: ColorsVU())),
        CHISplit('Categories', Icons.category_rounded,
            const Scaffold(body: CategoriesVU())),
        CHISplit('Delivery Citites', Icons.location_city_rounded,
            const Scaffold(body: DeliveryCitiesVU())),
        CHISplit(
            'Admins', Icons.group_rounded, const Scaffold(body: AdminsVU())),
      ]),
    );
  }

  @override
  HomeVM viewModelBuilder(BuildContext context) {
    return HomeVM();
  }
}
