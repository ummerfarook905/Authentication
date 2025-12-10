import 'package:authentication/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginPage extends StatelessWidget {
  final controller = Get.find<UserController>();

  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
   LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login"),),

      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: emailCtrl, decoration: InputDecoration(labelText: "Email"),),
            TextField(controller: passCtrl, decoration: InputDecoration(labelText: "Password"),),
            SizedBox(height: 20,),

            ElevatedButton(
              onPressed: (){
                bool success = controller.login(emailCtrl.text, passCtrl.text);

                if (success) {
                  Get.offAllNamed('/dashboard');
                } else {
                  Get.snackbar("Error", "Invalid Login");
                }
              }, 
              child: Text("Login")),
              TextButton(
                onPressed: (){
                  Get.offAllNamed('/signup');
                }, 
                child: Text("Dont have account"))

          ],
        ),
        ),
    );
  }
}