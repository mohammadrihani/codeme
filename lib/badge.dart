import 'package:flutter/material.dart';

class BadgeItem {
  final String label;
  final IconData icon;
  final bool earned;

  const BadgeItem(this.label, this.icon, this.earned);
}

class BadgeRow extends StatelessWidget {
  final List<BadgeItem> items;
  const BadgeRow({required this.items, super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final b in items)
          Opacity(
            opacity: b.earned ? 1 : 0.35,
            child: Chip(
              avatar: Icon(
                b.earned ? b.icon : Icons.lock,
                size: 18,
                color: b.earned ? const Color(0xFFFFB300) : null,
              ),
              label: Text(b.label),
            ),
          ),
      ],
    );
  }
}