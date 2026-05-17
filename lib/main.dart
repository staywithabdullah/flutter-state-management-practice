import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taskmanager/presentation/pages/task_page.dart';
import 'package:taskmanager/presentation/viewmodel/counter_viewmodel.dart';
import 'package:taskmanager/presentation/viewmodel/task_viewmodel.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<CounterViewmodel>(
          create: (_) => CounterViewmodel(),
        ),

        ChangeNotifierProvider<TaskViewmodel>(create: (_) => TaskViewmodel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: TaskPage());
  }
}
