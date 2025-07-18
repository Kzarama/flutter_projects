import 'package:flutter/material.dart';
import 'package:maps_flutter/components/counter_text.dart';
import 'dart:math' as math;

class Counter extends StatefulWidget {
  const Counter({super.key});

  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  int _counter = 0;
  Color _color = Colors.black;

  void _updateCount() => setState(() {
    _counter++;
    _color = Colors.primaries[math.Random().nextInt(Colors.primaries.length)];
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Counter provider - Inherited widget')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _updateCount(),
        child: const Icon(Icons.plus_one),
      ),
      body: Center(
        child: CounterProvider(
          counter: _counter,
          color: _color,
          child: const CounterText(),
        ),
      ),
    );
  }
}

class CounterProvider extends InheritedWidget {
  final int counter;
  final Color color;

  const CounterProvider({
    super.key,
    required this.counter,
    required this.color,
    required super.child,
  });

  @override
  bool updateShouldNotify(CounterProvider oldWidget) {
    return oldWidget.counter != counter || oldWidget.color != color;
  }

  static CounterProvider of(BuildContext context) {
    final provider = context
        .dependOnInheritedWidgetOfExactType<CounterProvider>();

    assert(provider != null, 'CounterProvider no esta en el contexto dado.');

    return provider!;
  }
}
