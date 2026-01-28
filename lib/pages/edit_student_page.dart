import 'package:flutter/material.dart';
import '../models/student.dart';

class EditStudentPage extends StatelessWidget {
  final Student student;

  const EditStudentPage({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    final prenomController = TextEditingController(text: student.prenom);
    final nomController = TextEditingController(text: student.nom);
    final matriculeController = TextEditingController(text: student.matricule);
    final classeController = TextEditingController(text: student.classe);
    final noteController = TextEditingController(
      text: student.note.toStringAsFixed(1),
    );

    return Scaffold(
      appBar: AppBar(title: const Text("Modifier l'étudiant")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: prenomController,
              decoration: const InputDecoration(labelText: "Prénom"),
            ),
            TextField(
              controller: nomController,
              decoration: const InputDecoration(labelText: "Nom"),
            ),
            TextField(
              controller: matriculeController,
              decoration: const InputDecoration(labelText: "Matricule"),
            ),
            TextField(
              controller: classeController,
              decoration: const InputDecoration(labelText: "Classe"),
            ),
            TextField(
              controller: noteController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Note (sur 20)"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              child: const Text("Modifier"),
              onPressed: () {
                final noteText = noteController.text.replaceAll(',', '.');
                final noteValue = double.tryParse(noteText) ?? 0.0;

                Navigator.pop(
                  context,
                  Student(
                    nom: nomController.text,
                    prenom: prenomController.text,
                    matricule: matriculeController.text,
                    classe: classeController.text,
                    note: noteValue.clamp(0.0, 20.0),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
