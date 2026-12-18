import 'package:flutter/material.dart';
import 'package:gerenciamento_estado_primeiro_builder/contracts/observable.dart';

class ChangeStateBuilder extends StatefulWidget {
  final Observable observable;
  const ChangeStateBuilder({super.key, required this.observable});

  @override
  State<ChangeStateBuilder> createState() => _ChangeStateBuilderState();
}

class _ChangeStateBuilderState extends State<ChangeStateBuilder> {
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
