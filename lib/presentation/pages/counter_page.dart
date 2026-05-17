import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taskmanager/presentation/viewmodel/counter_viewmodel.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Consumer<CounterViewmodel>(
          builder: (context, a, child) {
            return Text(
              a.count.toString(),
              style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
            );
          },
        ),
      ),
      floatingActionButton: Column(
        mainAxisSize: .min,
        spacing: 10,
        children: [
          FloatingActionButton(onPressed: () {
            context.read<CounterViewmodel>().increment();
          }, child: Icon(Icons.add)),
          FloatingActionButton(onPressed: () {
            context.read<CounterViewmodel>().decrement();
          }, child: Icon(Icons.remove)),
        ],
      ),
    );
  }
}
