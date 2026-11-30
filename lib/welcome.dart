import 'package:flutter/material.dart';
import 'mytextfield.dart';
import 'home.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final _nameController = TextEditingController();

  // the message shown under the button
  String _message = '';

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _onWelcomePressed() {
    final name = _nameController.text.trim();

    if (name.isEmpty) {
      setState(() {
        _message = 'Enter your name';
      });
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => HomeScreen(name: name)),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            MyTextField(hint: 'Enter your name', controller: _nameController),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _onWelcomePressed,
              child: const Text('Welcome'),
            ),
            const SizedBox(height: 16),
            Text(_message),
          ],
        ),
      ),
    );
  }
}
