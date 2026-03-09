

import 'package:flutter/material.dart';

class Dashboard extends StatefulWidget {
  String? name;
   Dashboard({super.key,this.name});

  @override
  State<Dashboard> createState() => _DashboardState();
}



class _DashboardState extends State<Dashboard> {
  List <Map<String,dynamic>> tasks =[
    
    {"title": "Welcome to To Do List", "completed": false},
    {"title": "Learn how things by 1PM", "completed": false},
    {"title": "Learn how to Codding at 2PM", "completed": false},
    {"title": "Have lunch at 4PM", "completed": false},
    {"title": "Going to travel at 6PM", "completed": false},
  ];
  final TextEditingController  taskController= TextEditingController();

void addTask(String taskTitle){
  if(taskTitle.isNotEmpty){
    setState(() {
      tasks.add({"title":taskTitle,"completed":false});
    });
;
      taskController.clear();
    

  }
 

} 
void _toggleTask(int index){
  setState(() {
    tasks[index]["completed"] =! tasks[index]["completed"];
  });
}
 void _deleteTask(int index){
    setState(() {
      tasks.removeAt(index);
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("To do List"),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 250,
              width: double.infinity,
              color: Colors.cyanAccent,
              margin: EdgeInsets.only(top: 30),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: NetworkImage('data:image/jpeg;base64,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'),
                    backgroundColor: Colors.white,
                  ),
                  SizedBox(height: 20,),
                  Text("Welcome ${widget.name}",style: TextStyle(fontWeight:FontWeight.bold,fontSize: 20),),
                  SizedBox(height: 10,),
                  // AnalogClock(
                  //   decoration:BoxDecoration(
                  //     color: Colors.white,
                  //     shape: BoxShape.circle,
                  //     boxShadow: [BoxShadow(blurRadius: 10,color: Colors.black)],
                  //   ),
                  //   isLive:true,
                  //   hourHandColor:Colors.blueGrey,
                  //   minuteHandColor:Colors.greenAccent

                  // )
                  
                  
                ],
              ),
            ),
            SizedBox(height: 20,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Task List",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                  SizedBox(height: 5,),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                           controller: taskController,
                          decoration: InputDecoration(
                            hintText: "Enter a new Task...",
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      IconButton(icon: Icon(Icons.add_circle,color:Colors.cyanAccent , size: 35,),
                      onPressed: () =>addTask(taskController.text),
                      ),
                    ],
                  ),
                  SizedBox(height: 10,),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: tasks.length,
                    itemBuilder:(context,index){
                      return Dismissible(
                        key:Key(tasks[index]["title"]),
                        background: Container(
                          color: Colors.red,
                          alignment: Alignment.centerRight,
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          child: Icon(Icons.delete,color: Colors.white,),
                        ),
                      
                        onDismissed: (direction){
                          _deleteTask(index);
                        },
                        child: Card(
                          child: ListTile(
                            leading: Checkbox(
                              value: tasks[index]["completed"], 
                              onChanged:(bool? value) {
                                _toggleTask(index);
                              }),
                            title: Text(
                              tasks[index]["title"],
                              style: TextStyle(
                                // color: Colors.cyanAccent,
                                decoration:tasks[index]["completed"]
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                ),),
                            
                            trailing: IconButton(
                              icon: Icon(Icons.delete,color:Colors.red),
                              onPressed: ()=>_deleteTask(index)),
                          ),
                        ),
                        );
                      
                     
                    } )
                ],
              ),
            )
          ],
        ),
      ),
     
              );

    
      
  }
}