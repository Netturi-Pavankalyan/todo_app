import 'package:flutter/material.dart';
import 'package:todo_app/util/todo_tile.dart';
import 'package:todo_app/util/dialog_box.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<List<dynamic>> todoList = [
    ["Wakeup early", false],
    ["Drink water", false],
  ];

  // Controller
   final TextEditingController _controller = TextEditingController();

  void saveNewTask() {
    String taskText = _controller.text.trim();

    if (taskText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter task name"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // 2️⃣ Duplicate validation
    bool alreadyExists = todoList.any(
      (task) =>
          task[0].toString().toLowerCase() ==
          taskText.toLowerCase(),
    );

    if (alreadyExists) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Task already exists"),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    // 3️⃣ Add task
    setState(() {
      todoList.add([taskText, false]);
    });

    _controller.clear();
    Navigator.pop(context);
  }


  void toggleCheck(int index, bool? value) {
    setState(() {
      todoList[index][1] = value!;
    });
  }

  void deleteTask(int index) {
    setState(() {
      todoList.removeAt(index);
    });
  }


  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: const Text("Todo App"),
        centerTitle: true,
        backgroundColor: Colors.grey,
      ),

      body: ListView.builder(
        itemCount: todoList.length,
        itemBuilder: (context, index) {
          return TodoTile(
            tName: todoList[index][0],
            isChecked: todoList[index][1],
            onChanged: (value) => toggleCheck(index, value),
            onDelete: () => deleteTask(index),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.grey,
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return DialogBox(
                controller: _controller,
                onSave: saveNewTask,
                onDelete: () => Navigator.of(context).pop(),
              );
            },
          );
        },
        child: const Text(
          "+",
          style: TextStyle(fontSize: 30),
        ),
      ),
    );
  }
}