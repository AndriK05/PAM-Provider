import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/todo_provider.dart';
import '../widgets/todo_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _controller = TextEditingController();

  void _addTodo() {
    context.read<TodoProvider>().addTodo(_controller.text);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TodoProvider>();
    final todos = provider.todos;

    return Scaffold(
      appBar: AppBar(title: const Text("Todo List"), centerTitle: true),
      body: Column(
        children: [
          // INPUT
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: "Tambah todo...",
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _addTodo(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(onPressed: _addTodo, child: const Text("Add")),
              ],
            ),
          ),

          // FILTER
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildFilterButton("ALL", Filter.all),
              _buildFilterButton("ACTIVE", Filter.active),
              _buildFilterButton("DONE", Filter.done),
            ],
          ),

          const SizedBox(height: 10),

          // LIST
          Expanded(
            child: todos.isEmpty
                ? const Center(child: Text("Belum ada todo"))
                : ListView.builder(
                    itemCount: todos.length,
                    itemBuilder: (context, index) {
                      return TodoTile(todo: todos[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterButton(String text, Filter filter) {
    final provider = context.read<TodoProvider>();

    return ElevatedButton(
      onPressed: () => provider.setFilter(filter),
      child: Text(text),
    );
  }
}
