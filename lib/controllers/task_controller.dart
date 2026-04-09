// ════════════════════════════════════════════════════
// COUCHE CONTRÔLEUR — controllers/task_controller.dart
// Rôle : Contenir toute la logique métier.
// Règle : Ce fichier ne contient AUCUN widget Flutter,
//         AUCUN appel à setState(), AUCUN BuildContext.
// ════════════════════════════════════════════════════

import '../models/task.dart';

class TaskController {
  // La liste des tâches — couche Données
  final List<Task> taskList = [];

  // Ajouter une tâche (avec validation)
  void addTask(String title) {
    if (title.trim().isEmpty) return;
    taskList.add(Task(title: title.trim()));
  }

  // Supprimer une tâche par index
  void deleteTask(int index) {
    if (index < 0 || index >= taskList.length) return;
    taskList.removeAt(index);
  }

  // Basculer l'état complété/non complété
  void toggleComplete(int index) {
    if (index < 0 || index >= taskList.length) return;
    taskList[index].isCompleted = !taskList[index].isCompleted;
  }

  // Getters utiles
  int get totalCount => taskList.length;
  int get completedCount => taskList.where((t) => t.isCompleted).length;
  List<Task> get completedTasks =>
      taskList.where((t) => t.isCompleted).toList();
  List<Task> get pendingTasks => taskList.where((t) => !t.isCompleted).toList();
}
