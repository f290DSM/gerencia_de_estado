import 'package:flutter/material.dart';

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Counter Page')),
      body: Column(
        mainAxisSize: .max,
        mainAxisAlignment: .center,
        crossAxisAlignment: .center,
        children: [
          SizedBox(width: double.infinity),
          Text('Valor do contador'),
          Text(
            _counter.toString(),
            style: Theme.of(context).textTheme.displayLarge,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.large(
        onPressed: _incrementCounter,
        child: const Icon(Icons.add),
      ),
    );
  }
}
