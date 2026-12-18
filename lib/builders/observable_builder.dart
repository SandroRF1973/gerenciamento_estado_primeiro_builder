import 'package:flutter/material.dart';
import 'package:gerenciamento_estado_primeiro_builder/contracts/observable.dart';

class ObservableBuilder extends StatefulWidget {
  final Observable observable;
  final Widget Function(BuildContext context) builder;
  const ObservableBuilder({super.key, required this.observable, required this.builder});

  @override
  State<ObservableBuilder> createState() => _ObservableBuilderState();
}

class _ObservableBuilderState extends State<ObservableBuilder> {
  @override
  initState() {
    widget.observable.addListener(rebuild);
    super.initState();
  }

  @override
  dispose() {
    widget.observable.removeListener(rebuild);
    super.dispose();
  }

  void rebuild() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return widget.builder(context);
  }
}
