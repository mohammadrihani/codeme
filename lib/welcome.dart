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
    final primary = Theme.of(context).colorScheme.primary;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
              colors: [Color(0xFF0B0F1A), Color(0xFF1F2A44)],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Container(
              width: 340,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 8),
                  const Text(
                    'CodeMe   ',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Learn to code, one language at a time',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.black54),
                  ),
                  const SizedBox(height: 24),
                  MyTextField(
                    hint: 'Enter your name',
                    controller: _nameController,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _onWelcomePressed,
                    child: const Text('Welcome'),
                  ),
                  const SizedBox(height: 12),
                  Text(_message, style: const TextStyle(color: Colors.red)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}