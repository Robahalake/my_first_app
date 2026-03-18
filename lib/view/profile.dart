import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0C29),
      appBar: AppBar(
        title: const Text(
          "USER PROTOCOL",
          style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.cyanAccent),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 30),
            Center(
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.cyanAccent.withAlpha(100),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: const CircleAvatar(
                  radius: 60,
                  backgroundColor: Colors.cyanAccent,
                  child: Icon(Icons.person, size: 80, color: Color(0xFF0F0C29)),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "NETRUNNER_001",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
            const Text(
              "Status: Level 5 Admin",
              style: TextStyle(color: Colors.cyanAccent, fontSize: 14),
            ),
            const SizedBox(height: 40),
            _buildProfileOption(Icons.settings, "System Settings"),
            _buildProfileOption(Icons.history, "Purchase Logs"),
            _buildProfileOption(Icons.security, "Security Protocols"),
            _buildProfileOption(Icons.help_outline, "Technical Support"),
            const Divider(
              color: Colors.white12,
              indent: 20,
              endIndent: 20,
              height: 40,
            ),
            _buildProfileOption(
              Icons.logout,
              "Terminate Session",
              isExit: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileOption(
    IconData icon,
    String title, {
    bool isExit = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: ListTile(
        leading: Icon(
          icon,
          color: isExit ? Colors.redAccent : Colors.cyanAccent,
        ),
        title: Text(
          title,
          style: TextStyle(
            color: isExit ? Colors.redAccent : Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: isExit ? Colors.redAccent.withAlpha(100) : Colors.white24,
        ),
        onTap: () {
          if (isExit) {
            Get.offAllNamed('/login');
          } else {
            // FIXED: Removed the 'colorTextS' error and fixed the snackbar logic
            Get.snackbar(
              "Accessing",
              "Opening $title...",
              snackPosition: SnackPosition.BOTTOM,
              backgroundColor: const Color(0xFF302B63),
              colorText: Colors.white,
            );
          }
        },
      ),
    );
  }
}
