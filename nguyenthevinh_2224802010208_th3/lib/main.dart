import 'package:flutter/material.dart';
import 'package:nguyenthevinh_2224802010208_th3/login_screen.dart';
import 'package:nguyenthevinh_2224802010208_th3/signup_screen.dart';
import 'package:nguyenthevinh_2224802010208_th3/reset_password_screen.dart';

void main() {
  runApp(const TH3());
}

class TH3 extends StatelessWidget {
  const TH3({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TH3',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const LoginScreen(),
    );
  }
}
