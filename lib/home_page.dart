import 'package:flutter/material.dart';
import 'package:to_do/tasks/tasks.dart';
import 'package:to_do/widgets/text_field.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final String title = "Todo Application";

  final TextEditingController _taskController = TextEditingController();
  Tasks tasks = Tasks([]);

  int updateIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          title,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        centerTitle: true,
        foregroundColor: Colors.white,
        backgroundColor: Colors.green,
      ),
      body: Container(
        margin: EdgeInsets.all(10.0),
        child: Column(
          children: <Widget>[
            Expanded(
              flex: 90,
              child: ListView.builder(
                itemBuilder: (BuildContext context, int index) {
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(8),
                    ),
                    color: Colors.green,
                    child: Container(
                      margin: EdgeInsets.only(left: 20),
                      alignment: Alignment.center,
                      padding: EdgeInsets.all(10),
                      child: Row(
                        children: <Widget>[
                          Expanded(
                            flex: 80,
                            child: Text(
                              tasks.tasks[index],
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
                            ),
                          ),
                          // Edit button
                          IconButton(
                            onPressed: () {
                              setState(() {
                                _taskController.text = tasks.tasks[index];
                                updateIndex = index;
                              });
                            },
                            icon: Icon(
                              Icons.edit,
                              size: 30,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(width: 10),
                          // Delete button
                          IconButton(
                            onPressed: () {
                              setState(() {
                                tasks.deleteTask(index);
                                _taskController.clear();
                              });
                            },
                            icon: Icon(
                              Icons.delete,
                              size: 30,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
                itemCount: tasks.length,
              ),
            ),
            TaskTextField(
              controller: _taskController,
              updateIndex: updateIndex,
              addTask: addList, // Pass the addList method
              updateTask: updateListItem, // Pass the updateListItem method
            ),
          ],
        ),
      ),
    );
  }

  void addList(String task) {
    setState(() {
      tasks.addTask(task);
      _taskController.clear();
    });
  }

  void updateListItem(String task, int index) {
    setState(() {
      bool taskEdited = tasks.editTask(index, task);
      if (taskEdited) {
        _taskController.clear();
        updateIndex = -1; // Reset update index
      } else {
        print(
          "There was an error editing task with index $index and task $task",
        );
      }
    });
  }

  void deleteItem(int index) {
    setState(() {
      bool taskDeleted = tasks.deleteTask(index);
      if (taskDeleted) {
        print("Task deleted at index $index");
      }
    });
  }
}
