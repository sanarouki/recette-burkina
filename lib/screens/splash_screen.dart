
import 'package:flutter/material.dart';
import 'home_screen.dart';
import '../constants/app_styles.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isSmallScreen = AppUtils.isSmallScreen(context);

    return Scaffold(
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
                    Colors.black.withOpacity(0.6),
                    Colors.black.withOpacity(0.7),
                    Colors.black.withOpacity(0.8),
                  ],
                ),
              ),
            ),
          ),

          // Contenu
          SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppUtils.getResponsivePadding(context),
                  vertical: AppSizes.paddingXLarge + 8,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: isSmallScreen ? 60 : 80),

                    // Logo
                    Container(
                      padding: const EdgeInsets.all(30),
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
                        size: isSmallScreen ? AppSizes.iconXLarge : 120,
                        color: AppColors.primary,
                      ),
                    ),

                    SizedBox(height: isSmallScreen ? 40 : 50),

                    // Titre
                    Text(
                      'Recettes du\nBurkina Faso',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: isSmallScreen ? 36 : 48,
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

                    const SizedBox(height: 16),

                    // Sous-titre
                    Text(
                      'Saveurs Authentiques du Faso',
                      style: TextStyle(
                        fontSize: isSmallScreen ? 18 : 22,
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

                    SizedBox(height: isSmallScreen ? 60 : 80),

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
                              fontSize: isSmallScreen ? 15 : 17,
                              color: AppColors.white,
                              fontWeight: FontWeight.w500,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: AppSizes.spaceXXLarge),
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

                    SizedBox(height: isSmallScreen ? 60 : 80),

                    // Bouton Découvrir (MODIFIÉ ICI)
                    SizedBox(
                      width: isSmallScreen ? double.infinity : 300,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const HomeScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: AppColors.white,
                          padding: EdgeInsets.symmetric(
                            vertical: isSmallScreen ? 18 : 20,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(AppSizes.radiusRound),
                          ),
                          elevation: 8,
                          shadowColor: Colors.black.withOpacity(0.4),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Découvrir les recettes',
                              style: TextStyle(
                                fontSize: isSmallScreen ? 16 : 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: AppSizes.spaceMedium),
                            const Icon(Icons.arrow_forward),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: AppSizes.paddingXLarge + 8),

                    // Badge nombre de recettes
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSizes.paddingMedium,
                        vertical: AppSizes.paddingSmall,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(AppSizes.radiusRound),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Text(
                        '17 recettes authentiques',
                        style: TextStyle(
                          fontSize: isSmallScreen ? 13 : 14,
                          color: AppColors.white,
                          fontWeight: FontWeight.bold,
                        ),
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
                          fontSize: isSmallScreen ? 12 : 13,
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
            size: isSmall ? AppSizes.iconMedium : AppSizes.iconMedium + 8,
          ),
        ),
        const SizedBox(height: AppSizes.spaceMedium),
        Text(
          label,
          style: TextStyle(
            color: AppColors.white,
            fontSize: isSmall ? 12 : 14,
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
}
