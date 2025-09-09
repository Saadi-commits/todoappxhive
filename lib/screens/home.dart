import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:hive/hive.dart';
import 'package:todohive/screens/hivedb.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final myBox = Hive.box('todos');
TodoApp db=TodoApp();
  final TextEditingController feildController=TextEditingController();
  
void initState(){
  if(myBox.get("TODOLIST")==null){
    print('Empty');
  }else{
    db.loadData();
  }
  super.initState();
}
  void checkBoxOperation(bool? value, int index){
    setState(() {
      db.todoList[index][1]= !db.todoList[index][1];
    });
    db.updateData();
  }
  void saveTask(){
    if(feildController.text.isNotEmpty){
      setState(() {
        db.todoList.add([feildController.text, false]);
        feildController.clear();
      });
      Navigator.pop(context);
      db.updateData();
    }
  }
  void createNewTask(){ 
    showDialog(
      context: context,
       builder: (context)=>AlertDialog(
        backgroundColor: Colors.purple,
        content: SizedBox(
          height: 140,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextField(
              controller: feildController,
              decoration: InputDecoration(
                
                filled: true,
                fillColor: Colors.white,
                border:OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(15)
                ),
                hintText: 'Add new Task'

              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                MaterialButton(
                  onPressed: (){
                    saveTask();
                  },
                  color: Colors.white,
                  child: const Text('Save'),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  MaterialButton(
                    
                  onPressed: (){
                    Navigator.pop(context);
                  },
                  color: Colors.white,
                  child: const Text('Cancel'),
                  )
              ],
            )
          ],
        ),
        ),
        
       ));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[200],
      appBar: AppBar(
        title: const Text("Todo List"),
        centerTitle: true,
        backgroundColor: Colors.purple,
      ),
      body: db.todoList.isEmpty  ?
      const Center(
        child: Text('No items added yet, Please add a task'),
      ):
      
      ListView.builder(
        itemCount: db.todoList.length,
        itemBuilder: (context, index){
          return Padding(
            padding:const EdgeInsets.only(
              left: 10,
              top: 20,
              right: 10,
            ),
            child:
            Slidable(
              key: UniqueKey(),
              closeOnScroll: false,
              endActionPane: ActionPane(
                motion: StretchMotion(),
                 children: [
                  SlidableAction(onPressed: (context){
                    setState(() {
                      db.todoList.removeAt(index);
                      db.updateData();
                    });
                  },
                  flex: 2,
                  icon: Icons.delete,
                  backgroundColor: Colors.redAccent,
                  borderRadius: BorderRadius.circular(15),
                  )
                 ]),
              child:
               Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.amber
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: Checkbox(
                          value: db.todoList[index][1],
                           onChanged: (value)=>checkBoxOperation(value, index),
                           activeColor: Colors.black,
                           
                           ),
                      ),
                         Expanded(
                          flex: 7,
                           child: Text(
                            db.todoList[index][0],
                           style: TextStyle(
                            fontSize: 15,
                            
                            fontWeight: FontWeight.w500,
                            decoration: db.todoList[index][1] ?
                            TextDecoration.lineThrough :null,
                            
                            color: db.todoList[index][1] ?
                               Colors.black :
                              Colors.white
                           ),
                           ),
                         )
                    ],
                  ),
                     
                ),
            )
           );
            
             
             
        }),
        floatingActionButton: FloatingActionButton(
          onPressed: (){
            createNewTask();
          },
          child: const Icon(Icons.add,
           color: Colors.white,
           
           ),
           backgroundColor: Colors.purple,
          ),
    );
  }
}