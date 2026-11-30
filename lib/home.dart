import 'package:flutter/material.dart';
import 'languages.dart';
import 'languagedropdown.dart';
import 'mytextfield.dart';

class HomeScreen extends StatefulWidget {
  final String name;
  const HomeScreen({super.key, required this.name});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _codeController = TextEditingController();

  Language? _selected;

  final Set<String> _completed = {};

  String _message = '';

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  int get _percent => _completed.length * 100 ~/ languages.length;

  String _clean(String code) => code.replaceAll(RegExp(r'\s+'), ' ').trim();

  void updateSelected(Language? lang) {
    setState(() {
      _selected = lang;
      _message = '';
      _codeController.clear();
    });
  }

  void _onCheckPressed() {
    final lang = _selected;
    if (lang == null) return;

    if (_clean(_codeController.text) == _clean(lang.sampleCode)) {
      setState(() {
        // a Set ignores duplicates, so repeating a language adds nothing
        _completed.add(lang.name);
        _message = 'Correct!';
      });
    } else {
      setState(() {
        _message = 'Not a match, try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final lang = _selected;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text('Hi, ${widget.name}!'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Back'),
            ),
            const SizedBox(height: 16),
            Text('Languages done: ${_completed.length} / ${languages.length}'),
            Text('Score: $_percent%'),
            const SizedBox(height: 16),
            LanguageDropdown(selected: lang, onChanged: updateSelected),
            const SizedBox(height: 16),
            if (lang != null) ...[
              Text(lang.material),
              const SizedBox(height: 16),
              const Text('Sample code:'),
              Text(lang.sampleCode),
              const SizedBox(height: 16),
              const Text('Type the sample code:'),
              MyTextField(hint: 'Enter the code', controller: _codeController),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: _onCheckPressed,
                child: const Text('Check'),
              ),
              Text(_message),
            ],
          ],
        ),
      ),
    );
  }
}
