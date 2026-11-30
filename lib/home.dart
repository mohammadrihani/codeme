import 'package:flutter/material.dart';
import 'languages.dart';
import 'codeblock.dart';
import 'languagedropdown.dart';
import 'mytextfield.dart';
import 'panel.dart';
import 'scorecard.dart';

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
    final titleStyle = Theme.of(context)
        .textTheme
        .titleMedium
        ?.copyWith(fontWeight: FontWeight.bold);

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
            TextButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
              label: const Text('Back'),
            ),
            ScoreCard(
              done: _completed.length,
              total: languages.length,
              percent: _percent,
            ),
            const SizedBox(height: 16),
            Panel(
              child: LanguageDropdown(selected: lang, onChanged: updateSelected),
            ),
            if (lang != null) ...[
              const SizedBox(height: 16),
              Panel(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('About ${lang.name}', style: titleStyle),
                    Image.asset(
                      lang.image,
                      width: 80,
                      height: 80,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 8),
                    Text(lang.material),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              CodeBlock(title: lang.name, code: lang.sampleCode),
              const SizedBox(height: 16),
              Panel(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Your turn', style: titleStyle),
                    const SizedBox(height: 12),
                    MyTextField(
                      hint: 'Type the sample code',
                      controller: _codeController,
                      maxLines:8,
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: _onCheckPressed,
                      child: const Text('Check'),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _message,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: _message == 'Correct!' ? Colors.green : Colors.red,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}