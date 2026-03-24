
import 'package:flutter/material.dart';

// ==================== COULEURS ====================
class AppColors {
  // Couleurs principales
  static const Color primary = Color(0xFFFF9800); // Orange
  static const Color primaryDark = Color(0xFFF57C00);
  static const Color primaryLight = Color(0xFFFFB74D);
  
  // Couleurs de catégories
  static const Color accompagnements = Colors.teal;
  static const Color boissons = Colors.blue;
  static const Color desserts = Colors.purple;
  static const Color entrees = Color(0xFFFF9800);
  static const Color grillades = Colors.deepOrange;
  static const Color plats = Colors.amber;
  
  // Couleurs système
  static const Color background = Color(0xFFF5F5F5);
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color grey = Colors.grey;
  static const Color red = Colors.red;
  static const Color green = Colors.green;
}

// ==================== TAILLES ====================
class AppSizes {
  // Padding
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;
  
  // Margin
  static const double marginSmall = 8.0;
  static const double marginMedium = 16.0;
  static const double marginLarge = 24.0;
  
  // Border radius
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 16.0;
  static const double radiusXLarge = 20.0;
  static const double radiusRound = 30.0;
  
  // Icônes
  static const double iconSmall = 16.0;
  static const double iconMedium = 24.0;
  static const double iconLarge = 40.0;
  static const double iconXLarge = 80.0;
  
  // Images
  static const double imageSmall = 60.0;
  static const double imageCard = 100.0;
  static const double imageLarge = 140.0;
  static const double imageHero = 200.0;
  static const double imageHeroLarge = 300.0;
  
  // Espacement
  static const double spaceSmall = 4.0;
  static const double spaceMedium = 8.0;
  static const double spaceLarge = 12.0;
  static const double spaceXLarge = 16.0;
  static const double spaceXXLarge = 20.0;
}

// ==================== STYLES DE TEXTE ====================
class AppTextStyles {
  // Titres
  static TextStyle titleLarge(BuildContext context, {Color? color}) {
    final isSmall = MediaQuery.of(context).size.width < 600;
    return TextStyle(
      fontSize: isSmall ? 28 : 36,
      fontWeight: FontWeight.bold,
      color: color ?? AppColors.white,
    );
  }
  
  static TextStyle titleMedium(BuildContext context, {Color? color}) {
    final isSmall = MediaQuery.of(context).size.width < 600;
    return TextStyle(
      fontSize: isSmall ? 22 : 26,
      fontWeight: FontWeight.bold,
      color: color ?? AppColors.primary,
    );
  }
  
  static TextStyle titleSmall(BuildContext context, {Color? color}) {
    final isSmall = MediaQuery.of(context).size.width < 600;
    return TextStyle(
      fontSize: isSmall ? 18 : 20,
      fontWeight: FontWeight.bold,
      color: color ?? AppColors.black,
    );
  }
  
  // Sous-titres
  static TextStyle subtitle(BuildContext context, {Color? color}) {
    final isSmall = MediaQuery.of(context).size.width < 600;
    return TextStyle(
      fontSize: isSmall ? 14 : 16,
      color: color ?? AppColors.white,
    );
  }
  
  // Corps de texte
  static TextStyle bodyLarge(BuildContext context, {Color? color}) {
    final isSmall = MediaQuery.of(context).size.width < 600;
    return TextStyle(
      fontSize: isSmall ? 16 : 18,
      color: color ?? AppColors.black,
    );
  }
  
  static TextStyle bodyMedium(BuildContext context, {Color? color}) {
    return TextStyle(
      fontSize: 14,
      color: color ?? AppColors.black,
      height: 1.5,
    );
  }
  
  static TextStyle bodySmall(BuildContext context, {Color? color}) {
    return TextStyle(
      fontSize: 12,
      color: color ?? Colors.grey.shade600,
    );
  }
  
  // Boutons
  static TextStyle button(BuildContext context, {Color? color}) {
    final isSmall = MediaQuery.of(context).size.width < 600;
    return TextStyle(
      fontSize: isSmall ? 16 : 18,
      fontWeight: FontWeight.bold,
      color: color ?? AppColors.white,
    );
  }
  
  // Badge
  static const TextStyle badge = TextStyle(
    fontSize: 12,
    color: AppColors.white,
  );
  
  // Caption
  static TextStyle caption(BuildContext context, {Color? color}) {
    return TextStyle(
      fontSize: 11,
      color: color ?? Colors.grey.shade600,
    );
  }
}

// ==================== DÉCORATIONS ====================
class AppDecorations {
  // Carte
  static BoxDecoration card({Color? color}) {
    return BoxDecoration(
      color: color ?? AppColors.white,
      borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 10,
          offset: const Offset(0, 2),
        ),
      ],
    );
  }
  
  // Carte avec élévation
  static BoxDecoration cardElevated({Color? color}) {
    return BoxDecoration(
      color: color ?? AppColors.white,
      borderRadius: BorderRadius.circular(AppSizes.radiusLarge),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 20,
          offset: const Offset(0, 10),
        ),
      ],
    );
  }
  
  // Gradient orange
  static BoxDecoration gradientOrange() {
    return BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          AppColors.primaryDark,
          AppColors.primary,
        ],
      ),
    );
  }
  
  // Badge arrondi
  static BoxDecoration badge({Color? color, Color? borderColor}) {
    return BoxDecoration(
      color: color ?? Colors.white.withOpacity(0.2),
      borderRadius: BorderRadius.circular(AppSizes.radiusRound),
      border: borderColor != null 
          ? Border.all(color: borderColor, width: 1.5)
          : null,
    );
  }
  
  // Input field
  static InputDecoration inputDecoration({
    required String label,
    IconData? icon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      labelText: label,
      prefixIcon: icon != null ? Icon(icon) : null,
      suffixIcon: suffixIcon,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
      ),
      filled: true,
      fillColor: Colors.grey.shade50,
    );
  }
}

// ==================== STYLES DE BOUTONS ====================
class AppButtonStyles {
  // Bouton principal
  static ButtonStyle primary(BuildContext context) {
    final isSmall = MediaQuery.of(context).size.width < 600;
    return ElevatedButton.styleFrom(
      backgroundColor: AppColors.primaryDark,
      foregroundColor: AppColors.white,
      padding: EdgeInsets.symmetric(vertical: isSmall ? 16 : 18),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
      ),
      elevation: 4,
    );
  }
  
  // Bouton outlined
  static ButtonStyle outlined(BuildContext context) {
    return OutlinedButton.styleFrom(
      foregroundColor: Colors.grey.shade700,
      side: BorderSide(color: Colors.grey.shade300),
    );
  }
  
  // Bouton texte
  static ButtonStyle text({Color? color}) {
    return TextButton.styleFrom(
      foregroundColor: color ?? AppColors.primaryDark,
    );
  }
}

// ==================== UTILITAIRES ====================
class AppUtils {
  // Vérifier si petit écran
  static bool isSmallScreen(BuildContext context) {
    return MediaQuery.of(context).size.width < 600;
  }
  
  // Obtenir padding responsive
  static double getResponsivePadding(BuildContext context) {
    return isSmallScreen(context) 
        ? AppSizes.paddingMedium 
        : AppSizes.paddingLarge;
  }
  
  // Obtenir la couleur d'une catégorie
  static Color getCategoryColor(String categorie) {
    switch (categorie) {
      case 'Accompagnements':
        return AppColors.accompagnements;
      case 'Boissons Locales':
        return AppColors.boissons;
      case 'Desserts':
        return AppColors.desserts;
      case 'Entrées':
        return AppColors.entrees;
      case 'Grillades':
        return AppColors.grillades;
      case 'Plats Principaux':
        return AppColors.plats;
      default:
        return AppColors.grey;
    }
  }
  
  // Obtenir l'icône d'une catégorie
  static IconData getCategoryIcon(String categorie) {
    switch (categorie) {
      case 'Accompagnements':
        return Icons.set_meal;
      case 'Boissons Locales':
        return Icons.local_drink;
      case 'Desserts':
        return Icons.cake;
      case 'Entrées':
        return Icons.egg_alt;
      case 'Grillades':
        return Icons.outdoor_grill;
      case 'Plats Principaux':
        return Icons.rice_bowl;
      default:
        return Icons.restaurant;
    }
  }
}
