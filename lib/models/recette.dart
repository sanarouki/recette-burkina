
class Recette {
  final String nom;
  final String categorie;
  final String description;
  final List<String> ingredients;
  final List<String> instructions;
  final String tempsPreparation;
  final String tempsCuisson;
  final int portions;
  final String difficulte;
  final String? image;
  final int likesDeBase;

  Recette({
    required this.nom,
    required this.categorie,
    required this.description,
    required this.ingredients,
    required this.instructions,
    required this.tempsPreparation,
    required this.tempsCuisson,
    required this.portions,
    required this.difficulte,
    this.image,
    this.likesDeBase = 0,
  });
}
