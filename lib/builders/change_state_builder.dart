import 'package:flutter/material.dart';
import 'package:gerenciamento_estado_primeiro_builder/contracts/observable.dart';

class ChangeStateBuilder extends StatefulWidget {
  final Observable observable;
  final Widget Function(BuildContext context) builder;
  const ChangeStateBuilder({super.key, required this.observable, required this.builder});

  @override
  State<ChangeStateBuilder> createState() => _ChangeStateBuilderState();
}

class _ChangeStateBuilderState extends State<ChangeStateBuilder> {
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
    return Container();
  }
}
