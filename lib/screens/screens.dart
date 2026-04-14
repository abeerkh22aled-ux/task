import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Screens extends StatelessWidget {
  const Screens({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp();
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
                title: "login",

                onConfirm: () {
                  controller.updateUser(
                    usernameController.text,
                    emailController.text,
                  );
                  Get.to(Scrrens1());
                },
              );
            },
            child: Text("a"),
          )
        ],
      ),
    ),
  );
}

class Scrrens1 {
}

