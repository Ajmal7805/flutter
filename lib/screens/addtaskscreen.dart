import 'package:flutter/material.dart';
import 'package:flutter_application_2/modals/providermodal.dart';
import 'package:provider/provider.dart';

class Addtaskscreen extends StatelessWidget {
  const Addtaskscreen({super.key});

  @override
  Widget build(BuildContext context) {
    String? addtaskvalue;
    final formkey = GlobalKey<FormState>();

    return Form(
      key: formkey,
      child: Container(
        color: Color(0xff757575),
        child: Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: Column(
            children: [
              Text(
                'Add Task',
                style: TextStyle(
                  fontSize: 30,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextFormField(
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter something';
                  }
                  return null;
                },
                autofocus: true,
                onChanged: (value) {
                  addtaskvalue = value;
                },
              ),
              SizedBox(height: 10),
              MaterialButton(
                onPressed: () {
                  if (formkey.currentState!.validate()) {
                    Provider.of<Providermodal>(
                      context,
                      listen: false,
                    ).addtask(addtaskvalue.toString());
                    Navigator.pop(context);
                  }
                },
                height: 50,
                minWidth: double.infinity,
                color: Colors.black,
                child: Text(
                  'Add',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
