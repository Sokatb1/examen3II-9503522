import 'package:flutter/material.dart';
import '../models/student.dart';
import 'add_student_page.dart';
import 'edit_student_page.dart';

class StudentPage extends StatefulWidget {
  const StudentPage({super.key});

  @override
  State<StudentPage> createState() => _StudentPageState();
}

class _StudentPageState extends State<StudentPage> {
  List<Student> students = [
    Student(
      nom: 'Toriyama',
      prenom: 'Mamadou',
      matricule: 'ETU001',
      classe: '3II',
      note: 15.5,
    ),
    Student(
      nom: 'Hitler',
      prenom: 'Traoré',
      matricule: 'ETU002',
      classe: '3II',
      note: 18.0,
    ),
    Student(
      nom: 'Kishimoto',
      prenom: 'Ibrahim',
      matricule: 'ETU003',
      classe: '3II',
      note: 12.5,
    ),
    Student(
      nom: 'Togashi',
      prenom: 'Aminata',
      matricule: 'ETU004',
      classe: '3II',
      note: 8.0,
    ),
    Student(
      nom: 'Kubo',
      prenom: 'Sekou',
      matricule: 'ETU005',
      classe: '3II',
      note: 14.0,
    ),
    Student(
      nom: 'Gojo',
      prenom: 'Sukuna',
      matricule: 'ETU006',
      classe: '3II',
      note: 9.5,
    ),
    Student(
      nom: 'Inoue',
      prenom: 'Boubacar',
      matricule: 'ETU007',
      classe: '3II',
      note: 16.5,
    ),
    Student(
      nom: 'Horikoshi',
      prenom: 'Kadiatou',
      matricule: 'ETU008',
      classe: '3II',
      note: 11.0,
    ),
  ];

  //CALCUL

  double calculerMoyenneGenerale() {
    if (students.isEmpty) return 0.0;
    double somme = 0.0;
    for (int i = 0; i < students.length; i++) {
      somme += students[i].note;
    }
    return somme / students.length;
  }

  double obtenirMeilleureNote() {
    if (students.isEmpty) return 0.0;
    double max = students[0].note;
    for (int i = 1; i < students.length; i++) {
      if (students[i].note > max) {
        max = students[i].note;
      }
    }
    return max;
  }

  double obtenirPlusFaibleNote() {
    if (students.isEmpty) return 0.0;
    double min = students[0].note;
    for (int i = 1; i < students.length; i++) {
      if (students[i].note < min) {
        min = students[i].note;
      }
    }
    return min;
  }

  int compterEtudiantsAdmis() {
    int compteur = 0;
    for (int i = 0; i < students.length; i++) {
      if (students[i].note >= 10.0) {
        compteur++;
      }
    }
    return compteur;
  }

  int compterEtudiantsAjournes() {
    int compteur = 0;
    for (int i = 0; i < students.length; i++) {
      if (students[i].note < 10.0) {
        compteur++;
      }
    }
    return compteur;
  }

  //  Supprimer étudiant
  void supprimerEtudiant(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmation'),
        content: const Text('Voulez-vous vraiment supprimer cet étudiant ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                students.removeAt(index);
              });
              Navigator.pop(context);
            },
            child: const Text('Supprimer', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Liste des Étudiants')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Statistiques de la classe',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  'Moyenne : ${calculerMoyenneGenerale().toStringAsFixed(2)}',
                ),
                Text(
                  'Meilleure note : ${obtenirMeilleureNote().toStringAsFixed(1)}',
                ),
                Text(
                  'Plus faible note : ${obtenirPlusFaibleNote().toStringAsFixed(1)}',
                ),
                Text('Admis : ${compterEtudiantsAdmis()}'),
                Text('Ajournés : ${compterEtudiantsAjournes()}'),
                Text('Total : ${students.length}'),
              ],
            ),
          ),

          Expanded(
            child: students.isEmpty
                ? const Center(child: Text('Aucun étudiant enregistré'))
                : ListView.builder(
                    itemCount: students.length,
                    itemBuilder: (context, index) {
                      final etudiant = students[index];
                      final estAdmis = etudiant.note >= 10;

                      return ListTile(
                        leading: CircleAvatar(
                          backgroundColor: estAdmis ? Colors.green : Colors.red,
                          child: Text(
                            etudiant.note.toStringAsFixed(1),
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                        title: Text('${etudiant.nom} ${etudiant.prenom}'),
                        subtitle: Text(etudiant.classe),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () async {
                                final result = await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        EditStudentPage(student: etudiant),
                                  ),
                                );
                                if (result != null)
                                  setState(() => students[index] = result);
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => supprimerEtudiant(index),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddStudentPage()),
          );
          if (result != null) setState(() => students.add(result));
        },
      ),
    );
  }
}
