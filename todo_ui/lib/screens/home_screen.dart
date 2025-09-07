import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/task_provider.dart';
import '../widgets/task_card.dart';
import 'add_task_screen.dart';
import 'task_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _fabController;

  // Multi-select state
  final Set<String> _selectedTasks = {};
  bool get isSelectionMode => _selectedTasks.isNotEmpty;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<TaskProvider>(context, listen: false).loadTasks();
    });

    _fabController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();
  }

  @override
  void dispose() {
    _fabController.dispose();
    super.dispose();
  }

  // -------------------------
  // Selection Helpers
  // -------------------------
  void _toggleSelection(String taskId) {
    setState(() {
      _selectedTasks.contains(taskId)
          ? _selectedTasks.remove(taskId)
          : _selectedTasks.add(taskId);
    });
  }

  void _clearSelection() => setState(() => _selectedTasks.clear());

  Future<void> _deleteSelected(BuildContext context) async {
    final taskProvider = Provider.of<TaskProvider>(context, listen: false);

    for (final id in List<String>.from(_selectedTasks)) {
      await taskProvider.deleteTask(id); // delete one by one
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("${_selectedTasks.length} task(s) deleted"),
        backgroundColor: Colors.red,
      ),
    );

    _clearSelection();
  }

  @override
  Widget build(BuildContext context) {
    final taskProvider = Provider.of<TaskProvider>(context);

    // Only allow delete if ALL selected tasks are completed
    final canDelete =
        _selectedTasks.isNotEmpty &&
        _selectedTasks.every(
          (id) => taskProvider.tasks.any(
            (t) => t.id == id && t.status == "completed",
          ),
        );

    return Scaffold(
      appBar: AppBar(
        title: isSelectionMode
            ? Text("${_selectedTasks.length} selected")
            : const Text("To-Do App"),
        centerTitle: true,
        elevation: 2,
        actions: [
          if (isSelectionMode)
            IconButton(
              icon: const Icon(Icons.close),
              onPressed: _clearSelection,
            ),
          if (isSelectionMode && canDelete)
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => _deleteSelected(context),
            ),
        ],
      ),

      // -------------------------
      // Body
      // -------------------------
      body: taskProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : taskProvider.tasks.isEmpty
          ? const Center(
              child: Text(
                "No tasks yet. Add some!",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: taskProvider.tasks.length,
              itemBuilder: (ctx, i) {
                final task = taskProvider.tasks[i];
                final isSelected = _selectedTasks.contains(task.id);

                return GestureDetector(
                  onLongPress: () => _toggleSelection(task.id),
                  onTap: () {
                    if (isSelectionMode) {
                      _toggleSelection(task.id);
                    } else {
                      // Navigate to detail page
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => TaskDetailScreen(task: task),
                        ),
                      );
                    }
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeOut,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Colors.teal.withOpacity(0.2)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TweenAnimationBuilder<double>(
                      duration: Duration(milliseconds: 300 + (i * 100)),
                      tween: Tween(begin: 0, end: 1),
                      curve: Curves.easeOut,
                      builder: (context, value, child) => Opacity(
                        opacity: value,
                        child: Transform.translate(
                          offset: Offset(0, (1 - value) * 20),
                          child: child,
                        ),
                      ),
                      // ✅ Pass only the title to TaskCard for cleaner UI
                      child: TaskCard(task: task, showDescription: false),
                    ),
                  ),
                );
              },
            ),

      // -------------------------
      // FAB
      // -------------------------
      floatingActionButton: !isSelectionMode
          ? ScaleTransition(
              scale: CurvedAnimation(
                parent: _fabController,
                curve: Curves.elasticOut,
              ),
              child: FloatingActionButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AddTaskScreen()),
                ),
                child: const Icon(Icons.add),
              ),
            )
          : null,
    );
  }
}
