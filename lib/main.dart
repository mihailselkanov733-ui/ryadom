import 'package:flutter/material.dart';

import 'app_state.dart';
import 'screens/child_screen.dart';
import 'screens/parent_screen.dart';
import 'theme.dart';

void main() {
  runApp(const RyadomApp());
}

class RyadomApp extends StatefulWidget {
  const RyadomApp({super.key});

  @override
  State<RyadomApp> createState() => _RyadomAppState();
}

class _RyadomAppState extends State<RyadomApp> {
  final AppState _state = AppState();
  bool _parentMode = true;

  @override
  void dispose() {
    _state.dispose();
    super.dispose();
  }

  void _switchMode() {
    setState(() => _parentMode = !_parentMode);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Рядом',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      home: AnimatedBuilder(
        animation: _state,
        builder: (context, _) {
          return _parentMode
              ? ParentScreen(state: _state, onSwitchMode: _switchMode)
              : ChildScreen(state: _state, onSwitchMode: _switchMode);
        },
      ),
    );
  }
}
