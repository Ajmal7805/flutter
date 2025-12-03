import 'package:flutter/material.dart';
import 'package:flutter_application_2/modals/providermodal.dart';
import 'package:flutter_application_2/widgets/tasktile.dart';
import 'package:provider/provider.dart';

class Tasklist extends StatelessWidget {
  const Tasklist({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<Providermodal>(
      builder: (context, data, child) {
        return ListView.builder(
          itemBuilder: (context, index) {
            final fetchtask = data.tasklists[index];
            return Tasktile(
             ontap: () {
               data.deletetask(fetchtask);
             },
              onChanged:(value) {
                data.updatetask(fetchtask);
                
              },
              name: fetchtask.taskname,
              ischeck: fetchtask.trueorfals,
            );
          },

          itemCount: data.itemcount,
        );
      },
    );
  }
}
