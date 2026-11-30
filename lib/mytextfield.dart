import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {
  final Function(String)? f; // optional: called whenever the text changes
  final String hint; // hintText of the TextField
  final TextEditingController? controller; // optional: reads/clears the text

  const MyTextField({
    required this.hint,
    this.f,
    this.controller,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300.0,
      height: 50.0,
      child: TextField(
        controller: controller,
        style: const TextStyle(fontSize: 18.0),
        decoration: InputDecoration(
          border: const OutlineInputBorder(),
          hintText: hint,
        ),
        onChanged: f,
      ),
    );
  }
}
