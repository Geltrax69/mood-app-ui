import 'package:flutter/material.dart';
import 'app.dart';
import 'theme.dart';

void main() => runApp(const _App());

class _App extends StatelessWidget {
  const _App();
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mood — Paul Wilson',
      debugShowCheckedModeBanner: false,
      theme: MoodTheme.light(),
      home: const MoodApp(),
    );
  }
}
