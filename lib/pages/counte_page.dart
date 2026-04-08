import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gerencia_de_estado/pages/providers/app_providers.dart';

class CounterPage extends ConsumerWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final counter = ref.watch(counterProvider);
    print('Building CounterPage');
    print('Counter: $counter');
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
            counter.toString(),
            style: Theme.of(context).textTheme.displayLarge,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.large(
        onPressed: () {
          ref.read(counterProvider.notifier).state++;
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
