import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {
  final Function(String)? f;
  final String hint;
  final TextEditingController? controller;
  final int maxLines;

  const MyTextField({
    required this.hint,
    this.f,
    this.controller,
    this.maxLines = 1,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      minLines: maxLines,
      maxLines: maxLines,
      style: const TextStyle(fontSize: 18.0),
      decoration: InputDecoration(hintText: hint),
      onChanged: f,
    );
  }
}