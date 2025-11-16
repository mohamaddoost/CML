import 'package:flutter/material.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          "assets/logo/app_logo.png",
          width: 100,
        ),
        const SizedBox(height: 10),
        Text(
          "نرم افزار مراقبت های cml",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            letterSpacing: 4,
            color: Colors.grey.shade800,
          ),
        ),
      ],
    );
  }
}
