import 'package:flutter/material.dart';
import 'package:flutter_application_2/widgets/tasklist.dart';

class Alltasks extends StatelessWidget {
  const Alltasks({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text('all tasks')),body: Tasklist(),);
  }
}
