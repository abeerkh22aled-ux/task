import 'package:flutter/material.dart';
import 'package:get_x/get.dart';
import 'package:untitled5/controoler/usercontrooler.dart';
import 'package:untitled5/screens/screens.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,

      home: Screens(),


    );


  }


  }



