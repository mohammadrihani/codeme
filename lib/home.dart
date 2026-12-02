
import 'package:flutter/material.dart';
import 'languages.dart';
import 'theme.dart';
import 'badge.dart';
import 'codeblock.dart';
import 'languagedropdown.dart';
import 'mytextfield.dart';
import 'panel.dart';
import 'quizview.dart';
import 'scorecard.dart';
import 'gradepage.dart';

class HomeScreen extends StatefulWidget {
  final String name;
  const HomeScreen({super.key, required this.name});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _codeController = TextEditingController();

  Language? _selected;
  int _tab = 0;

  final Set<String> _codeDone = {};

  final Map<String, int> _quizBest = {};

  String _message = '';
  bool _correct = false;

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  int get _percent {
    double points = 0;
    for (final l in languages) {
      if (_codeDone.contains(l.name)) points += 50;
      points += (_quizBest[l.name] ?? 0) / l.quiz.length * 50;
    }
    return (points / languages.length).round();
  }

  // true when every language has its code test passed AND its quiz finished
  bool get _allDone =>
      _codeDone.length == languages.length &&
          _quizBest.length == languages.length;

  List<BadgeItem> get _badges => [
    for (final l in languages)
      BadgeItem('${l.name} Done', Icons.code, _codeDone.contains(l.name)),
    BadgeItem(
      'Quiz Ace',
      Icons.bolt,
      languages.any((l) => _quizBest[l.name] == l.quiz.length),
    ),
    BadgeItem('Master', Icons.emoji_events, _percent == 100),
  ];

  String _clean(String code) =>
      code.replaceAll(RegExp(r'\s+'), ' ').trim();

  void updateSelected(Language? lang) {
    setState(() {
      _selected = lang;
      _tab = 0;
      _message = '';
      _correct = false;
      _codeController.clear();
    });
  }

  void _onCheckPressed() {
    final lang = _selected;
    if (lang == null) return;

    FocusScope.of(context).unfocus();

    if (_clean(_codeController.text) == _clean(lang.sampleCode)) {
      setState(() {
        _codeDone.add(lang.name);
        _correct = true;
        _message = 'Correct!';
      });
    } else {
      setState(() {
        _correct = false;
        _message = 'Wrong, try again.';
      });
    }
  }

  void _onQuizFinished(Language lang, int correct) {
    setState(() {
      final best = _quizBest[lang.name] ?? -1;
      if (correct > best) _quizBest[lang.name] = correct;
    });
  }

  void _openGrade() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => GradeScreen(
          name: widget.name,
          percent: _percent,
          badges: _badges,
        ),
      ),
    );
  }

  Widget _codeTab(Language lang, TextStyle? titleStyle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
                maxLines: 8,
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: _onCheckPressed,
                child: const Text('Check'),
              ),
              if (_message.isNotEmpty) ...[
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: _correct
                        ? const Color(0xFFDFF5E3)
                        : const Color(0xFFFDE2E2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    _message,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: _correct
                          ? const Color(0xFF1B7F3B)
                          : const Color(0xFFB42318),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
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
        actions: [
          IconButton(
            icon: Icon(
                isDark(context) ? Icons.light_mode : Icons.dark_mode),
            onPressed: () {
              themeMode.value =
              isDark(context) ? ThemeMode.light : ThemeMode.dark;
            },
          ),
        ],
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
              done: languages
                  .where((l) =>
              _codeDone.contains(l.name) &&
                  _quizBest.containsKey(l.name))
                  .length,
              total: languages.length,
              percent: _percent,
            ),
            const SizedBox(height: 16),
            Panel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Badges', style: titleStyle),
                  const SizedBox(height: 8),
                  BadgeRow(items: _badges),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Panel(
              child: LanguageDropdown(
                selected: lang,
                onChanged: updateSelected,
              ),
            ),
            if (lang != null) ...[
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: SegmentedButton<int>(
                  showSelectedIcon: false,
                  segments: const [
                    ButtonSegment(value: 0, label: Text('Material')),
                    ButtonSegment(value: 1, label: Text('Sample Code')),
                    ButtonSegment(value: 2, label: Text('Quiz')),
                  ],
                  selected: {_tab},
                  onSelectionChanged: (s) =>
                      setState(() => _tab = s.first),
                ),
              ),
              const SizedBox(height: 16),


              if (_tab == 0)
                Panel(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Image.asset(
                          lang.image,
                          height: 150,
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(lang.material),
                    ],
                  ),
                ),

              if (_tab == 1) _codeTab(lang, titleStyle),
              if (_tab == 2)
                QuizView(
                  key: ValueKey(lang.name),
                  questions: lang.quiz,
                  onFinished: (n) => _onQuizFinished(lang, n),
                ),
            ],
            if (_allDone) ...[
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _openGrade,
                child: const Text('See final grade'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
