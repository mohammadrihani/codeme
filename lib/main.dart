import 'package:flutter/material.dart';
import 'welcome.dart';
import 'theme.dart';

void main() {
  runApp(
    ValueListenableBuilder<ThemeMode>(
      valueListenable: themeMode,
      builder: (context, mode, _) => MaterialApp(
        title: 'CodeLearn',
        debugShowCheckedModeBanner: false,
        theme: lightTheme,
        darkTheme: darkTheme,
        themeMode: mode,
        home: const WelcomeScreen(),
      ),
    ),
  );
}