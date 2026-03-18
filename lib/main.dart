import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'view/login.dart';
import 'view/homescreen.dart';
import 'view/gadgets.dart'; // This is your 'tindi clothes.dart' equivalent
import 'view/cart.dart';
import 'view/profile.dart';
import 'view/dashboard.dart';

void main() {
  runApp(
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/login',
      getPages: [
        GetPage(name: '/login', page: () => const LoginScreen()),
        GetPage(name: '/homescreen', page: () => const HomeScreen()),
        GetPage(name: '/gadgets', page: () => const GadgetDetails()),
        GetPage(name: '/cart', page: () => const CartScreen()),
        GetPage(name: '/profile', page: () => const ProfileScreen()),
        GetPage(name: '/dashboard', page: () => const DashboardScreen()),
      ],
    ),
  );
}
