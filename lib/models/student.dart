class Student {
  String nom;
  String prenom;
  String matricule;
  String classe;
  double note; // note sur 20

  Student({
    required this.nom,
    required this.prenom,
    required this.matricule,
    required this.classe,
    required this.note,
  });

  String get fullName => '$prenom $nom';
}
