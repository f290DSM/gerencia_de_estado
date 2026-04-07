import 'package:flutter/material.dart';

class CounterProvider extends InheritedWidget {
  const CounterProvider({
    super.key,
    required super.child,
    required this.counter,
    required this.increment,
  });

  final int counter;
  final VoidCallback increment;

  static CounterProvider of(BuildContext context) {
    final result = context
        .dependOnInheritedWidgetOfExactType<CounterProvider>();
    assert(result != null, 'CounterProvider not found');
    return result!;
  }

  @override
  bool updateShouldNotify(CounterProvider oldWidget) {
    return counter != oldWidget.counter;
  }
}
