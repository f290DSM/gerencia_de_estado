import 'package:flutter/material.dart';
import 'package:gerencia_de_estado/counter_provider.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final counterProvider = CounterProvider.of(context);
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
            counterProvider.counter.toString(),
            style: Theme.of(context).textTheme.displayLarge,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.large(
        onPressed: counterProvider.increment,
        child: const Icon(Icons.add),
      ),
    );
  }
}
