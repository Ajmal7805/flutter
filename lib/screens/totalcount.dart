import 'package:flutter/material.dart';
import 'package:flutter_application_2/modals/providermodal.dart';
import 'package:flutter_application_2/screens/alltasks.dart';
import 'package:provider/provider.dart';

class Totalcount extends StatelessWidget {
  const Totalcount({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: TextButton(
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => Alltasks(),));
          },
          child: Text('${Provider.of<Providermodal>(context).itemcount} Tasks'),
        ),
      ),
    );
  }
}
