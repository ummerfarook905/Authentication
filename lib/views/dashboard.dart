import 'package:authentication/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardScreen extends StatelessWidget {

  final controller = Get.find<UserController>();
  DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dashboard"),),
      body: Center(
        child: Obx(() =>Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Welcome, ${controller.name.value}", style: TextStyle(fontSize: 24),),
            Text("Email: ${controller.email.value}", style: TextStyle(fontSize: 18),)
          ],
        )),
      ),
    );
  }
}