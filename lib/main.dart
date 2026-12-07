import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/app_bottom_nav.dart';

void main() {
  runApp(const FloraApp());
}

class FloraApp extends StatelessWidget {
  const FloraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FloraScan AI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const _TempShell(),
    );
  }
}

class _TempShell extends StatefulWidget {
  const _TempShell();

  @override
  State<_TempShell> createState() => _TempShellState();
}

class _TempShellState extends State<_TempShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const Center(child: Text('FloraScan AI')),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
      ),
    );
  }
}
