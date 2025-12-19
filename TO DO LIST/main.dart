import 'package:flutter/material.dart';
import 'fourbage.dart';
import 'fivebage.dart'; // تأكد من استيراد Fivebage

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'November 2022 Calendar',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Roboto',
      ),
      home: const Fivebage(), // غير هذا السطر ليستخدم Fivebage بدلاً من Fourbage
    );
  }
}  


