import 'package:flutter/material.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0C29),
      appBar: AppBar(
        title: const Text("Your Inventory"),
        backgroundColor: Colors.cyanAccent,
      ),
      body: const Center(
        child: Text(
          "No Gadgets in Cart",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
