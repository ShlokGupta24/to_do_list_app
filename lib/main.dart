
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: InputScreen(),
    );
  }
}
class InputScreen extends StatefulWidget {
  const InputScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _InputScreenState createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  TextEditingController taskController = TextEditingController();
  List<String> tasks = [];
  String displayText1 = '';
  List<bool> ischecked=[];
  int deletedindex=0;
  String deletedtask='';

void addTask() {
    if (taskController.text.isNotEmpty) {
      setState(() {
        tasks.add(taskController.text);
        taskController.clear(); // Clear the text box
        ischecked.add(false);
      });
    }
  }

void deletetask(int index){
  setState(() {
    tasks.removeAt(index);
    
  });
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('To Do List App'), backgroundColor: Colors.deepPurple[300],),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: taskController,
              decoration: InputDecoration(
                labelText: 'Enter task',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {addTask();
              },
              child: Text('Add'),
            ),
            SizedBox(height: 16),
            Text('You have ${tasks.length} tasks to do'),
            SizedBox(height: 16,),
            Expanded(
             child: ListView.builder(itemCount: tasks.length,itemBuilder: (context, index){
               return Card(
             child: ListTile(trailing: IconButton(icon: Icon(Icons.delete, semanticLabel: 'Delete',), 
              onPressed: () { deletetask(index); 
               deletedindex=index;
               deletedtask=tasks[index];
             }, ), title: Text('Task ${index+1}: ${tasks[index]}'),
                leading: Checkbox(value: ischecked[index], onChanged:(bool? value){
                  setState(() {
                    ischecked[index]=value!;
                  });
                } ),
                
              )
              
               );
            }
            
            )
            ),
            SizedBox(height: 16,),
            ElevatedButton(onPressed: (){setState(() {
              tasks.clear();
            });}, child: Text('Clear All')),
          ]
        ),
      )
    );
  }
}
