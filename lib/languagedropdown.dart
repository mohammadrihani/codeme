import 'package:flutter/material.dart';
import 'languages.dart';


class LanguageDropdown extends StatelessWidget {
  final Language? selected;
  final Function(Language?) onChanged;

  const LanguageDropdown({
    required this.selected,
    required this.onChanged,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButton<Language>(
      isExpanded: true,
      underline: const SizedBox(),
      value: selected,
      hint: const Text('Choose a language'),
      items: [
        for (final lang in languages)
          DropdownMenuItem(value: lang, child: Text(lang.name)),
      ],
      onChanged: onChanged,
    );
  }
}