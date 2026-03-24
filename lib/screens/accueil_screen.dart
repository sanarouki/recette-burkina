
import 'package:flutter/material.dart';
import '../constants/app_styles.dart';

class AccueilScreen extends StatelessWidget {
  const AccueilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isSmallScreen = AppUtils.isSmallScreen(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Image de fond (Babenda)
          Positioned.fill(
            child: Image.asset(
              'assets/images/babenda.jpg',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  decoration: AppDecorations.gradientOrange(),
                );
              },
            ),
          ),

          // Overlay sombre pour la lisibilité
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.5),
                    Colors.black.withOpacity(0.6),
                    Colors.black.withOpacity(0.7),
                  ],
                ),
              ),
            ),
          ),

          // Contenu
          SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(AppUtils.getResponsivePadding(context)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: isSmallScreen ? 40 : 60),

                    // Logo
                    Container(
                      padding: const EdgeInsets.all(25),
                      decoration: BoxDecoration(
                        color: AppColors.white.withOpacity(0.95),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.restaurant_menu,
                        size: isSmallScreen ? 70 : 90,
                        color: AppColors.primary,
                      ),
                    ),

                    SizedBox(height: isSmallScreen ? 30 : 40),

                    // Titre
                    Text(
                      'Recettes du\nBurkina Faso',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: isSmallScreen ? 32 : 42,
                        fontWeight: FontWeight.bold,
                        color: AppColors.white,
                        height: 1.2,
                        shadows: [
                          Shadow(
                            color: Colors.black.withOpacity(0.5),
                            offset: const Offset(2, 2),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Sous-titre
                    Text(
                      'Saveurs Authentiques du Faso',
                      style: TextStyle(
                        fontSize: isSmallScreen ? 16 : 20,
                        fontWeight: FontWeight.w500,
                        color: AppColors.white,
                        letterSpacing: 1.2,
                        shadows: [
                          Shadow(
                            color: Colors.black.withOpacity(0.5),
                            offset: const Offset(1, 1),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: isSmallScreen ? 40 : 60),

                    // Description
                    Container(
                      padding: const EdgeInsets.all(AppSizes.paddingLarge),
                      decoration: BoxDecoration(
                        color: AppColors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(AppSizes.radiusLarge),
                        border: Border.all(
                          color: AppColors.white.withOpacity(0.3),
                          width: 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 15,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Text(
                            'Découvrez les meilleures recettes traditionnelles burkinabè',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: isSmallScreen ? 14 : 16,
                              color: AppColors.white,
                              fontWeight: FontWeight.w500,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: AppSizes.spaceXLarge),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              _buildFeature(Icons.egg_alt, 'Entrées', isSmallScreen),
                              _buildFeature(Icons.rice_bowl, 'Plats', isSmallScreen),
                              _buildFeature(Icons.cake, 'Desserts', isSmallScreen),
                            ],
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: isSmallScreen ? 40 : 60),

                    // Statistiques
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildStat('17', 'Recettes', isSmallScreen),
                        Container(
                          width: 2,
                          height: 40,
                          color: AppColors.white.withOpacity(0.3),
                        ),
                        _buildStat('6', 'Catégories', isSmallScreen),
                        Container(
                          width: 2,
                          height: 40,
                          color: AppColors.white.withOpacity(0.3),
                        ),
                        _buildStat('100%', 'Burkinabè', isSmallScreen),
                      ],
                    ),

                    SizedBox(height: isSmallScreen ? 40 : 60),

                    // Message de bienvenue
                    Container(
                      padding: const EdgeInsets.all(AppSizes.paddingLarge),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(AppSizes.radiusLarge),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: 15,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Icon(
                            Icons.navigation,
                            color: AppColors.white,
                            size: isSmallScreen ? 30 : 40,
                          ),
                          const SizedBox(height: AppSizes.spaceMedium),
                          Text(
                            'Utilisez les onglets ci-dessus pour naviguer',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: isSmallScreen ? 13 : 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: AppSizes.spaceXXLarge),

                    // Info projet
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSizes.paddingMedium,
                        vertical: AppSizes.paddingSmall,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(AppSizes.radiusRound),
                      ),
                      child: Text(
                        'Projet UTS L3 - 2026',
                        style: TextStyle(
                          fontSize: isSmallScreen ? 11 : 12,
                          color: AppColors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),

                    const SizedBox(height: AppSizes.spaceXXLarge),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeature(IconData icon, String label, bool isSmall) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(AppSizes.paddingMedium - 4),
          decoration: BoxDecoration(
            color: AppColors.white.withOpacity(0.25),
            shape: BoxShape.circle,
            border: Border.all(
              color: AppColors.white.withOpacity(0.4),
              width: 2,
            ),
          ),
          child: Icon(
            icon,
            color: AppColors.white,
            size: isSmall ? AppSizes.iconMedium : AppSizes.iconMedium + 4,
          ),
        ),
        const SizedBox(height: AppSizes.spaceSmall),
        Text(
          label,
          style: TextStyle(
            color: AppColors.white,
            fontSize: isSmall ? 11 : 13,
            fontWeight: FontWeight.w600,
            shadows: [
              Shadow(
                color: Colors.black.withOpacity(0.5),
                offset: const Offset(1, 1),
                blurRadius: 3,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStat(String value, String label, bool isSmall) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: isSmall ? 24 : 32,
            fontWeight: FontWeight.bold,
            color: AppColors.white,
            shadows: [
              Shadow(
                color: Colors.black.withOpacity(0.5),
                offset: const Offset(2, 2),
                blurRadius: 4,
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: isSmall ? 11 : 13,
            color: AppColors.white,
            fontWeight: FontWeight.w500,
            shadows: [
              Shadow(
                color: Colors.black.withOpacity(0.5),
                offset: const Offset(1, 1),
                blurRadius: 3,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
