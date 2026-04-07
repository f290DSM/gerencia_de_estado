import 'package:flutter/material.dart';
import 'package:gerencia_de_estado/counter_provider.dart';

class OtherPage extends StatelessWidget {
  const OtherPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = CounterProvider.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Other Page'), actions: [
        IconButton(
          icon: const Icon(Icons.add),
          onPressed: provider.increment,
        ),
      ]),
      body: Center(
        child: Text('Counter value: ${provider.counter}'),
      ),
    );
  }
}