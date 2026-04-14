import 'package:flutter/material.dart';
import 'package:get/get.dart';
class Scrrens1 extends StatelessWidget {
  const Scrrens1({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp();
  }
}


  final usernameController = TextEditingController();
  final emailController = TextEditingController();

  @override
  Widget build(BuildContext context, dynamic controller) {
    usernameController.text = controller.username.value;
    emailController.text = controller.email.value;

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: usernameController,
              decoration: InputDecoration(labelText: "Username"),
            ),
            TextField(
              controller: emailController,
              decoration: InputDecoration(labelText: "Email"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Get.defaultDialog(

                  onConfirm: () {
                    controller.updateUser(
                      usernameController.text,
                      emailController.text,
                    );
                    Get.back(); 
                  },
                );
              },
              child: Text("A"),
            )
          ],
        ),
      ),
    );
  }

