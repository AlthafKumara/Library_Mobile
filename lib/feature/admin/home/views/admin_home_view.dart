import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:library_mobile/feature/auth/logout/controller/logout_controller.dart';

class AdminHomeView extends GetView<LogoutController> {
  const AdminHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Admin Home User"),
          ElevatedButton(
            onPressed: () => controller.handleLogout(),

            child: Text("Logout"),
          ),
        ],
      ),
    );
  }
}
