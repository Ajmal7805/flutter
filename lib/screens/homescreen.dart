import 'package:flutter/material.dart';
import 'package:flutter_application_2/modals/providermodal.dart';
import 'package:flutter_application_2/screens/addtaskscreen.dart';
import 'package:flutter_application_2/screens/totalcount.dart';
import 'package:flutter_application_2/widgets/tasklist.dart';
import 'package:provider/provider.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (context) {
              return Addtaskscreen();
            },
          );
        },
        child: Icon(Icons.add),
      ),
      appBar: AppBar(
        title: Text('${Provider.of<Providermodal>(context).itemcount} Tasks'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Totalcount()),
              );
            },
            icon: Icon(Icons.arrow_forward),
          ),
        ],
      ),
      body: Column(children: [Expanded(child: Tasklist())]),
    );
  }
}
