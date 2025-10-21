// lib/screens/home_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/todo_provider.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final TextEditingController _taskController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('To-Do List Provider'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // --- Bagian Input Tugas Baru ---
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _taskController,
                    decoration: const InputDecoration(
                      labelText: 'Tambah tugas baru (min. 3 karakter)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  onPressed: () {
                    if (_taskController.text.isNotEmpty) {
                      Provider.of<TodoProvider>(context, listen: false)
                          .addTask(_taskController.text);
                      _taskController.clear();
                    }
                  },
                  child: const Icon(Icons.add),
                ),
              ],
            ),
          ),

          // --- Bagian Daftar Tugas ---
          Expanded(
            child: Consumer<TodoProvider>(
              builder: (context, todoProvider, child) {
                if (todoProvider.tasks.isEmpty) {
                  return const Center(child: Text('Tugas masih kosong!'));
                }

                return ListView.builder(
                  itemCount: todoProvider.tasks.length,
                  itemBuilder: (context, index) {
                    final task = todoProvider.tasks[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      child: ListTile(
                        leading: Checkbox(
                          value: task.isDone,
                          onChanged: (value) {
                            Provider.of<TodoProvider>(context, listen: false)
                                .toggleTaskStatus(task.id);
                          },
                        ),
                        title: Text(
                          task.title,
                          style: TextStyle(
                            decoration: task.isDone
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                            color: task.isDone ? Colors.grey : null,
                          ),
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.redAccent),
                          onPressed: () {
                            Provider.of<TodoProvider>(context, listen: false)
                                .deleteTask(task.id);
                          },
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}