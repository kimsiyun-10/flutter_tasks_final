import 'package:flutter/material.dart';
import 'models/task.dart'; 
import 'widgets/add_task_bottom_sheet.dart'; 

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Tasks App",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orangeAccent),
        useMaterial3: true,
      ),
      home: const TaskHomePage(),
    );
  }
}

class TaskHomePage extends StatefulWidget {
  const TaskHomePage({super.key});

  @override
  State<TaskHomePage> createState() => _TaskHomePageState();
}

class _TaskHomePageState extends State<TaskHomePage> {
  
  final List<Task> tasks = [];

  
  void addTodo() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, 
      builder: (context) {
        return AddTaskBottomSheet(
          onSave: (Task newTask) {
          
            setState(() {
              tasks.add(newTask);
            });

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('새 할 일: ${newTask.title} 저장됨!')),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    const studentName = '시윤';

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: const Text(
          "시윤`s Tasks",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

     
      body: tasks.isEmpty
          ? Align(
              alignment: const Alignment(0, -0.8),
              child: Container(
                margin: const EdgeInsets.all(20),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.assignment_add, color: Colors.orange, size: 100),
                    SizedBox(height: 12),
                    Text(
                      "아직 할 일이 없음",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      "할 일을 추가하고 시윤`s Tasks에서\n할 일을 추적하세요.",
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    title: Text(task.title),
                    subtitle:
                        task.description != null ? Text(task.description!) : null,
                    trailing: Icon(
                      task.isFavorite ? Icons.star : Icons.star_border,
                      color: task.isFavorite ? Colors.orange : Colors.grey,
                    ),
                  ),
                );
              },
            ),

     
      floatingActionButton: FloatingActionButton(
        onPressed: addTodo,
        backgroundColor: Colors.orange,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white, size: 24),
      ),
    );
  }
}
