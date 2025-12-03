import 'package:flutter/material.dart';

class Tasktile extends StatelessWidget {
  final String? name;
  final bool? ischeck;
  final GestureTapCallback? ontap;
  final Function(bool?)? onChanged;
  const Tasktile({
    super.key,
    this.name,
    this.ischeck,
    this.onChanged,
     this.ontap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        name!,
        style: TextStyle(
          decoration: ischeck! ? TextDecoration.lineThrough : null,
        ),
      ),
      subtitle: IconButton(
        onPressed:ontap,
        icon: Icon(Icons.delete, color: Colors.red),
      ),
      trailing: Checkbox(value: ischeck, onChanged: onChanged),
    );
  }
}
