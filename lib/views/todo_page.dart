import 'package:flutter/material.dart';
import '../models/task.dart';

class TodoPage extends StatefulWidget {
  final List<Task> tasks;

  const TodoPage({super.key, required this.tasks});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final TextEditingController _controller =
  TextEditingController();

  // Ajouter une tâche
  void addTask() {
    if (_controller.text.trim().isNotEmpty) {
      setState(() {
        widget.tasks.add(
          Task(title: _controller.text.trim()),
        );
        _controller.clear();
      });
    }
  }

  // Supprimer une tâche
  void deleteTask(int index) {
    setState(() {
      widget.tasks.removeAt(index);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    // Calcul de la progression
    int total = widget.tasks.length;

    int completed = widget.tasks
        .where((task) => task.isDone)
        .length;

    double progress = total == 0 ? 0.0 : completed / total;

    return Scaffold(
      backgroundColor: const Color(0xFF180E19),

      appBar: AppBar(
        title: const Text('My Tasks'),
        backgroundColor: const Color(0xFF9D174D),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Plan your day',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFFF9A8D4),
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Small steps, big achievements.',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 20),

            // Carte de progression
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF2D1B2C),
                borderRadius: BorderRadius.circular(20),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Your progress',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFF9A8D4),
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    '$completed / $total tasks completed',
                    style: const TextStyle(
                      color: Colors.white70,
                    ),
                  ),

                  const SizedBox(height: 12),

                  LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(10),
                    backgroundColor: const Color(0xFF713F61),
                    color: const Color(0xFFF472B6),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    '${(progress * 100).round()}%',
                    style: const TextStyle(
                      color: Color(0xFFF472B6),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // Saisie d'une nouvelle tâche
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    onSubmitted: (_) => addTask(),

                    decoration: InputDecoration(
                      hintText: 'Add a new task...',
                      prefixIcon: const Icon(
                        Icons.edit_note,
                        color: Color(0xFFF472B6),
                      ),
                      filled: true,
                      fillColor: const Color(0xFF2D1B2C),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                FilledButton(
                  onPressed: addTask,
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFFBE185D),
                    padding: const EdgeInsets.all(18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Icon(
                    Icons.add,
                    color: Colors.white,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Liste des tâches
            Expanded(
              child: widget.tasks.isEmpty
                  ? const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.checklist,
                      size: 70,
                      color: Color(0xFFF472B6),
                    ),

                    SizedBox(height: 15),

                    Text(
                      'No tasks yet',
                      style: TextStyle(
                        color: Color(0xFFF9A8D4),
                        fontSize: 20,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      'Add your first task!',
                      style: TextStyle(
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              )
                  : ListView.builder(
                itemCount: widget.tasks.length,

                itemBuilder: (context, index) {
                  final task = widget.tasks[index];

                  return Card(
                    color: const Color(0xFF2D1B2C),
                    margin: const EdgeInsets.only(bottom: 12),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),

                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),

                      leading: Checkbox(
                        value: task.isDone,
                        activeColor: const Color(0xFFDB2777),
                        checkColor: Colors.white,

                        onChanged: (value) {
                          setState(() {
                            task.isDone = value ?? false;
                          });
                        },
                      ),

                      title: Text(
                        task.title,
                        style: TextStyle(
                          fontSize: 16,
                          color: task.isDone
                              ? Colors.white54
                              : Colors.white,

                          decoration: task.isDone
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                        ),
                      ),

                      trailing: IconButton(
                        icon: const Icon(
                          Icons.delete_outline,
                          color: Color(0xFFF472B6),
                        ),
                        onPressed: () => deleteTask(index),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}