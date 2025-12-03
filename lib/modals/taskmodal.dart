class Taskmodal{
  final String? taskname;
   bool? trueorfals;
  Taskmodal({this.taskname,this.trueorfals=false});

  void toggledone(){
    trueorfals=!trueorfals!;
  }
}