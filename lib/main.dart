import 'package:flutter/material.dart';
import 'package:gerenciamento_estado_primeiro_builder/builders/observable_builder.dart';
import 'package:gerenciamento_estado_primeiro_builder/classes/counter_state.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: false),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final counterState = CounterState();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            ObservableBuilder(
              observable: counterState,
              builder: (context, child) {
                return Column(children: [Text('Valor do estado do ChangeState: ${counterState.counter}'), child!]);
              },
              child: const Text('Child widget'),
            ),
            ElevatedButton(
              onPressed: () {
                counterState.increment();
              },
              child: const Text('Incrementar'),
            ),
          ],
        ),
      ),
    );
  }
}
