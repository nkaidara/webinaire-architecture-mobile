// ════════════════════════════════════════════════════
// COUCHE MODÈLE — models/task.dart
// Rôle : Définir la structure des données.
// Règle : Ce fichier ne contient AUCUNE logique métier,
//         AUCUN appel réseau, AUCUN widget Flutter.
// ════════════════════════════════════════════════════

class Task {
  final String title;
  bool isCompleted;
  final DateTime createdAt;

  Task({
    required this.title,
    this.isCompleted = false,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  @override
  String toString() => 'Task(title: $title, done: $isCompleted)';
}