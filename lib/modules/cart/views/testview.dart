import 'package:flutter/material.dart';

class Testview extends StatefulWidget {
  const Testview({super.key});

  @override
  State<Testview> createState() => _CounterAppState();
}

class _CounterAppState extends State<Testview> {
  int _counter = 0;
  void _increment() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: _increment,
      child: Text('Đã bấm: $_counter lần'),
    );
  }
}
