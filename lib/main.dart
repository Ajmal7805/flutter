import 'package:flutter/material.dart';
import 'package:flutter_application_2/modals/providermodal.dart';
import 'package:flutter_application_2/screens/homescreen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<Providermodal>(
      create: (context) => Providermodal(),
      child: MaterialApp(
        title: 'Flutter Demo',
        home: Homescreen()
      ),
    );
  }
}

