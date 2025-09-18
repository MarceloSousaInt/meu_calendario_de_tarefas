import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

// Modelo simples para representar uma tarefa
class Task {
  String title;
  bool isCompleted;

  Task({required this.title, this.isCompleted = false});
}

// Repositório de dados em memória para simular um banco de dados
class TaskRepository {
  static final Map<String, List<Task>> _tasks = {};

  static List<Task> getTasksForDate(DateTime date) {
    final dateKey = DateFormat('yyyy-MM-dd').format(date);
    return _tasks[dateKey] ?? [];
  }

  static void addTaskForDate(DateTime date, Task task) {
    final dateKey = DateFormat('yyyy-MM-dd').format(date);
    if (_tasks[dateKey] == null) {
      _tasks[dateKey] = [];
    }
    _tasks[dateKey]!.add(task);
  }
    
  static void removeTaskForDate(DateTime date, Task task) {
    final dateKey = DateFormat('yyyy-MM-dd').format(date);
    _tasks[dateKey]?.remove(task);
  }
}

class TaskListScreen extends StatefulWidget {
  final DateTime selectedDate;
  const TaskListScreen({super.key, required this.selectedDate});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  final TextEditingController _taskController = TextEditingController();
  late List<Task> _tasksForDay;

  @override
  void initState() {
    super.initState();
    // Carrega as tarefas para o dia selecionado
    _tasksForDay = TaskRepository.getTasksForDate(widget.selectedDate);
    _sortTasks(); // Ordena as tarefas ao iniciar
  }

  // Lógica de ordenação: pendentes primeiro, depois concluídas, ambas em ordem alfabética
  void _sortTasks() {
    _tasksForDay.sort((a, b) {
      if (a.isCompleted == b.isCompleted) {
        return a.title.toLowerCase().compareTo(b.title.toLowerCase()); // Ordem alfabética
      }
      return a.isCompleted ? 1 : -1; // Pendentes (false) vêm primeiro
    });
  }

  // Função para exibir o diálogo de adicionar nova tarefa
  void _showAddTaskDialog() {
    _taskController.clear();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Adicionar Nova Tarefa', style: TextStyle(color: Theme.of(context).primaryColor)),
        content: TextField(
          controller: _taskController,
          autofocus: true,
          decoration: const InputDecoration(labelText: 'Descrição da tarefa'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              if (_taskController.text.isNotEmpty) {
                final newTask = Task(title: _taskController.text);
                setState(() {
                  TaskRepository.addTaskForDate(widget.selectedDate, newTask);
                  _tasksForDay = TaskRepository.getTasksForDate(widget.selectedDate);
                  _sortTasks();
                });
                Navigator.of(ctx).pop();
              }
            },
            child: const Text('Adicionar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tarefas de ${DateFormat('dd/MM/yyyy', 'pt_BR').format(widget.selectedDate)}'),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: _tasksForDay.isEmpty
          // Mensagem exibida quando não há tarefas
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.check_box_outline_blank, size: 80, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  const Text(
                    'Nenhuma tarefa para este dia.',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                  const Text(
                    'Adicione uma nova tarefa no botão +',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            )
          // Lista de tarefas
          : ListView.builder(
              padding: const EdgeInsets.all(8.0),
              itemCount: _tasksForDay.length,
              itemBuilder: (ctx, index) {
                final task = _tasksForDay[index];
                return Card(
                  color: task.isCompleted ? Colors.white.withOpacity(0.7) : Colors.white,
                  child: ListTile(
                    // Checkbox para marcar como concluída
                    leading: Checkbox(
                      value: task.isCompleted,
                      onChanged: (value) {
                        setState(() {
                          task.isCompleted = value ?? false;
                          _sortTasks(); // Reordena a lista ao mudar o status
                        });
                      },
                      activeColor: Theme.of(context).primaryColor,
                    ),
                    // Título da tarefa
                    title: Text(
                      task.title,
                      style: TextStyle(
                        decoration: task.isCompleted
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                        color: task.isCompleted ? Colors.grey : Colors.black,
                      ),
                    ),
                    // Botão para remover a tarefa
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.redAccent),
                      onPressed: () {
                        setState(() {
                           TaskRepository.removeTaskForDate(widget.selectedDate, task);
                           _tasksForDay = TaskRepository.getTasksForDate(widget.selectedDate);
                           _sortTasks();
                        });
                      },
                    ),
                  ),
                );
              },
            ),
      // Botão flutuante para adicionar tarefas
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTaskDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
