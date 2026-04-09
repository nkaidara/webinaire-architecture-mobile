// ════════════════════════════════════════════════════
// COUCHE VUE — views/add_task_screen.dart
// Rôle : Collecter le titre d'une nouvelle tâche.
// Règle : Renvoie la valeur au HomeScreen via pop().
//         Ne crée pas elle-même la tâche (c'est le ctrl).
// ════════════════════════════════════════════════════

import 'package:flutter/material.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final TextEditingController _textCtrl = TextEditingController();
  bool _hasError = false;

  void _save() {
    if (_textCtrl.text.trim().isEmpty) {
      setState(() => _hasError = true);
      return;
    }
    // pop() renvoie la valeur saisie au HomeScreen
    // C'est le HomeScreen qui appellera _ctrl.addTask()
    Navigator.pop(context, _textCtrl.text.trim());
  }

  @override
  void dispose() {
    _textCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FB),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E5FA8),
        title: const Text(
          'Nouvelle tâche',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Indicateur pédagogique de couche MVC
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFD6E4F7),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFF1E5FA8), width: 0.8),
              ),
              child: const Text(
                '📌 Couche VUE — AddTaskScreen\n'
                'Collecte les données et les renvoie\n'
                'au HomeScreen via Navigator.pop()',
                style: TextStyle(fontSize: 11, color: Color(0xFF1E5FA8)),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _textCtrl,
              autofocus: true,
              onChanged: (_) => setState(() => _hasError = false),
              decoration: InputDecoration(
                labelText: 'Titre de la tâche',
                hintText: 'Ex : Préparer le webinaire FORCE-N',
                errorText: _hasError ? 'Le titre ne peut pas être vide' : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Color(0xFF1E5FA8), width: 2),
                ),
                prefixIcon: const Icon(Icons.edit, color: Color(0xFF1E5FA8)),
              ),
              onSubmitted: (_) => _save(),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _save,
              icon: const Icon(Icons.check, color: Colors.white),
              label: const Text(
                'Enregistrer',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE87722),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}