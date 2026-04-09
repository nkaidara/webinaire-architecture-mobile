// ════════════════════════════════════════════════════
// COUCHE VUE — views/home_screen.dart
// Rôle : Afficher la liste des tâches.
// Règle : Appelle UNIQUEMENT le controller pour toute
//         action. Ne contient AUCUNE logique métier.
// ════════════════════════════════════════════════════

import 'package:agenda_app/views/task_card.dart';
import 'package:flutter/material.dart';
import '../controllers/task_controller.dart';
import 'add_task_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Instanciation du contrôleur — couche Logique
  final TaskController _ctrl = TaskController();

  // Navigation vers AddTaskScreen et récupération du résultat
  Future<void> _goToAdd() async {
    final newTitle = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => const AddTaskScreen()),
    );
    // setState() = rafraîchir l'UI uniquement, pas de logique ici
    if (newTitle != null) {
      setState(() => _ctrl.addTask(newTitle));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FB),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E5FA8),
        title: const Text(
          'My Tasks',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFE87722),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${_ctrl.completedCount}/${_ctrl.totalCount}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: _ctrl.taskList.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.check_circle_outline,
                      size: 64, color: Colors.grey),
                  SizedBox(height: 12),
                  Text(
                    'Aucune tâche pour l\'instant.',
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Appuyez sur + pour en ajouter une.',
                    style: TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _ctrl.taskList.length,
              itemBuilder: (ctx, i) => TaskCard(
                task: _ctrl.taskList[i],
                onToggle: () => setState(() => _ctrl.toggleComplete(i)),
                onDelete: () => setState(() => _ctrl.deleteTask(i)),
              ),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _goToAdd,
        backgroundColor: const Color(0xFFE87722),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
