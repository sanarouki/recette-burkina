
class AuthService {
  // Liste d'utilisateurs (simulation)
  static final Map<String, String> _users = {
    'admin': 'admin123',
    'user': 'user123',
    'demo': 'demo123',
  };

  // Utilisateur actuellement connecté
  static String? _currentUser;

  // Vérifier les identifiants
  static bool login(String username, String password) {
    if (_users.containsKey(username) && _users[username] == password) {
      _currentUser = username;
      return true;
    }
    return false;
  }

  // Inscription d'un nouveau utilisateur
  static bool register(String username, String password) {
    // Vérifier si l'utilisateur existe déjà
    if (_users.containsKey(username)) {
      return false; // Utilisateur déjà existe
    }
    
    // Ajouter le nouveau utilisateur
    _users[username] = password;
    return true;
  }

  // Déconnexion
  static void logout() {
    _currentUser = null;
  }

  // Obtenir l'utilisateur connecté
  static String? getCurrentUser() {
    return _currentUser;
  }

  // Vérifier si un utilisateur est connecté
  static bool isLoggedIn() {
    return _currentUser != null;
  }

  // Obtenir la liste des utilisateurs (pour aide)
  static List<String> getAvailableUsers() {
    return _users.keys.toList();
  }

  // Obtenir le mot de passe d'un utilisateur (pour aide)
  static String? getPassword(String username) {
    return _users[username];
  }
}