
// Service de likes simple SANS base de données
class LikesService {
  // Stockage en mémoire
  static final Map<String, int> _likesSupplementaires = {};
  static final Set<String> _userLikes = {};

  // Likes de base pour chaque recette
  static final Map<String, int> _likesDeBase = {
    'Beignets Haricots (Koose)': 42,
    'Alloco': 38,
    'Riz Gras': 156,
    'Tô de Mil': 89,
    'Babenda': 67,
    'Dégué': 93,
    'Beignets de Banane': 71,
    'Bissap (Jus d\'Hibiscus)': 124,
    'Gnamakoudji (Jus de Gingembre)': 56,
    'Zom-koom (Bouillie de Mil)': 48,
    'Choukouya (Viande Grillée Épicée)': 102,
    'Brochettes de Poulet Bicyclette': 78,
    'Poisson Braisé': 64,
    'Attiéké': 42,
    'Igname Bouillie': 33,
    'Frites de Patate Douce': 45,
  };

  // Liker une recette
  static void likeRecette(String nomRecette) {
    _userLikes.add(nomRecette);
    _likesSupplementaires[nomRecette] = 
        (_likesSupplementaires[nomRecette] ?? 0) + 1;
  }

  // Unliker une recette
  static void unlikeRecette(String nomRecette) {
    _userLikes.remove(nomRecette);
    if (_likesSupplementaires.containsKey(nomRecette)) {
      final current = _likesSupplementaires[nomRecette]!;
      _likesSupplementaires[nomRecette] = current > 0 ? current - 1 : 0;
    }
  }

  // Vérifier si liké
  static bool hasUserLiked(String nomRecette) {
    return _userLikes.contains(nomRecette);
  }

  // Obtenir le total
  static int getTotalLikes(String nomRecette) {
    final base = _likesDeBase[nomRecette] ?? 0;
    final supplementaires = _likesSupplementaires[nomRecette] ?? 0;
    return base + supplementaires;
  }

  // Obtenir les favoris
  static List<String> getUserLikedRecettes() {
    return _userLikes.toList();
  }
}
