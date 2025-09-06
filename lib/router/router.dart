import 'package:ecommerce_frontend/auth/login/login_vu.dart';
import 'package:ecommerce_frontend/auth/privacy_policy/privacy_policy.dart';
import 'package:ecommerce_frontend/home/home_vu.dart';
import 'package:ecommerce_frontend/home/orders/orders_vu.dart';
import 'package:ecommerce_frontend/home/products/products_vu.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final GoRouter router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const LoginVU();
      },
      routes: <RouteBase>[
        GoRoute(
            path: 'home',
            builder: (BuildContext context, GoRouterState state) {
              return const HomeVU();
            },
            routes: [
              GoRoute(
                path: 'products',
                builder: (BuildContext context, GoRouterState state) {
                  return const ProductsVU();
                },
              ),
              GoRoute(
                path: 'orders',
                builder: (BuildContext context, GoRouterState state) {
                  return const OrdersVU();
                },
              ),
            ]),
      ],
    ),
    GoRoute(
      path: '/privacy',
      builder: (BuildContext context, GoRouterState state) {
        return const PrivacyPolicyVU();
      },
    )
  ],
);
