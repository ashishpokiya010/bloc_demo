import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/counter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      home: BlocProvider(create: (_) => CounterBloc(), child: MyHomePage()),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late final counterBloc = context.read<CounterBloc>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Theme.of(context).colorScheme.inversePrimary),
      body: Center(
        child: Column(
          spacing: 20,
          children: [
            BlocBuilder<CounterBloc, int>(
              builder: (context, state) {
                return Text('$state', style: const TextStyle(fontSize: 72, fontWeight: FontWeight.bold));
              },
            ),
            FloatingActionButton(
              onPressed: () => context.read<CounterBloc>().add(CounterIncrement()),

              child: const Icon(Icons.add),
            ),
            FloatingActionButton(
              onPressed: () => context.read<CounterBloc>().add(CounterDecrement()),
              child: const Icon(Icons.remove),
            ),
          ],
        ),
      ),
    );
  }
}
