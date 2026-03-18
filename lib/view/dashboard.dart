import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0C29),
      appBar: AppBar(
        title: const Text("System Stats"),
        backgroundColor: Colors.black,
      ),
      body: const Center(
        child: Text(
          "Performance: 100%",
          style: TextStyle(color: Colors.greenAccent),
        ),
      ),
    );
  }
}
