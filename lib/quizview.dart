import 'package:flutter/material.dart';
import 'languages.dart';
import 'panel.dart';

class QuizView extends StatefulWidget {
  final List<Question> questions;
  final Function(int) onFinished;

  const QuizView({
    required this.questions,
    required this.onFinished,
    super.key,
  });

  @override
  State<QuizView> createState() => _QuizViewState();
}

class _QuizViewState extends State<QuizView> {
  int _index = 0;
  int _correct = 0;
  int? _picked; // option tapped for the current question
  bool _finished = false;

  void _pick(int i) {
    if (_picked != null) return; // already answered
    setState(() {
      _picked = i;
      if (i == widget.questions[_index].answer) _correct++;
    });
  }

  void _next() {
    if (_index == widget.questions.length - 1) {
      setState(() => _finished = true);
      widget.onFinished(_correct);
    } else {
      setState(() {
        _index++;
        _picked = null;
      });
    }
  }

  void _retry() {
    setState(() {
      _index = 0;
      _correct = 0;
      _picked = null;
      _finished = false;
    });
  }

  Widget _option(Question q, int i) {
    Color? fill;
    Color border = Theme.of(context).dividerColor;

    if (_picked != null) {
      if (i == q.answer) {
        fill = const Color(0x331B7F3B);
        border = const Color(0xFF1B7F3B);
      } else if (i == _picked) {
        fill = const Color(0x33B42318);
        border = const Color(0xFFB42318);
      }
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => _pick(i),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: fill,
            border: Border.all(color: border),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(q.options[i]),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.questions.length;

    if (_finished) {
      return Panel(
        child: Column(
          children: [
            const Text(
              'Quiz complete',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              '$_correct / $total correct',
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: _retry, child: const Text('Try again')),
          ],
        ),
      );
    }

    final q = widget.questions[_index];
    final isLast = _index == total - 1;

    return Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Question ${_index + 1} of $total'),
          const SizedBox(height: 8),
          Text(
            q.question,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          for (var i = 0; i < q.options.length; i++) _option(q, i),
          if (_picked != null) ...[
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: _next,
              child: Text(isLast ? 'Finish' : 'Next'),
            ),
          ],
        ],
      ),
    );
  }
}