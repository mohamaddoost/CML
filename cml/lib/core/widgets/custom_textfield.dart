import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final bool obscureText;

  const CustomTextField({
    super.key,
    required this.label,
    required this.controller,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      textAlign: TextAlign.right, // متن داخل TextField راست‌چین شود
      textDirection: TextDirection.rtl, // جهت متن RTL
      decoration: InputDecoration(
        label: Align(
          alignment: Alignment.centerRight, // label سمت راست
          child: Text(
            label,
            textAlign: TextAlign.right,
          ),
        ),
        alignLabelWithHint: true,
        hintTextDirection: TextDirection.rtl,
      ),
    );
  }
}
