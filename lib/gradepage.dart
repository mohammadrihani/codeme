import 'package:flutter/material.dart';
import 'badge.dart';
import 'panel.dart';

class GradeScreen extends StatelessWidget {
  final String name;
  final int percent;
  final List<BadgeItem> badges;

  const GradeScreen({
    required this.name,
    required this.percent,
    required this.badges,
    super.key,
  });

  String get _grade {
    if (percent >= 90) return 'A';
    if (percent >= 80) return 'B';
    if (percent >= 70) return 'C';
    if (percent >= 60) return 'D';
    return 'F';
  }

  String get _message {
    if (percent >= 90) return 'Outstanding work, $name!';
    if (percent >= 80) return 'Great job, $name!';
    if (percent >= 70) return 'Good effort, $name!';
    if (percent >= 60) return 'Nice try, $name. Keep practicing!';
    return 'Keep going, $name. You can do it!';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Final Grade')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 16),
            SizedBox(
              width: 160,
              height: 160,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned.fill(
                    child: CircularProgressIndicator(
                      value: percent / 100,
                      strokeWidth: 12,
                    ),
                  ),
                  Text(
                    _grade,
                    style: const TextStyle(
                      fontSize: 64,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              '$percent%',
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(_message, textAlign: TextAlign.center),
            const SizedBox(height: 24),
            Panel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Badges',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  BadgeRow(items: badges),
                ],
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.popUntil(context, (r) => r.isFirst),
              child: const Text('Start over'),
            ),
          ],
        ),
      ),
    );
  }
}