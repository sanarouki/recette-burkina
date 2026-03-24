
import 'package:flutter/material.dart';
import '../data/recettes_data.dart';
import 'categorie_screen.dart';
import '../constants/app_styles.dart';

class MenuScreen extends StatelessWidget {
  final bool isInHomeScreen;
  
  const MenuScreen({super.key, this.isInHomeScreen = false});

  @override
  Widget build(BuildContext context) {
    final categories = RecettesData.getCategories();
    final isSmallScreen = AppUtils.isSmallScreen(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // En-tête uniquement si pas dans HomeScreen
          if (!isInHomeScreen)
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(AppUtils.getResponsivePadding(context)),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(AppSizes.radiusRound),
                  bottomRight: Radius.circular(AppSizes.radiusRound),
                ),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.restaurant_menu,
                    size: isSmallScreen ? 50 : 60,
                    color: AppColors.white,
                  ),
                  const SizedBox(height: AppSizes.spaceLarge),
                  Text(
                    'Saveurs du Faso',
                    style: AppTextStyles.titleMedium(context, color: AppColors.white),
                  ),
                  const SizedBox(height: AppSizes.spaceMedium),
                  Text(
                    'Choisissez une catégorie',
                    style: AppTextStyles.subtitle(context),
                  ),
                ],
              ),
            ),

          // En-tête simplifié si dans HomeScreen
          if (isInHomeScreen)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSizes.paddingLarge),
              child: Column(
                children: [
                  Text(
                    'Catégories de Recettes',
                    style: AppTextStyles.titleMedium(context, color: AppColors.primaryDark),
                  ),
                  const SizedBox(height: AppSizes.spaceSmall),
                  Text(
                    'Explorez nos ${categories.length} catégories',
                    style: AppTextStyles.bodyMedium(context),
                  ),
                ],
              ),
            ),

          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(AppUtils.getResponsivePadding(context)),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final categorie = categories[index];
                final nbRecettes = RecettesData.getRecettesByCategorie(categorie).length;
                final categoryColor = AppUtils.getCategoryColor(categorie);
                final categoryIcon = AppUtils.getCategoryIcon(categorie);

                return Card(
                  margin: const EdgeInsets.only(bottom: AppSizes.marginMedium),
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSizes.radiusLarge),
                  ),
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CategorieScreen(categorie: categorie),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(AppSizes.radiusLarge),
                    child: Padding(
                      padding: EdgeInsets.all(
                        isSmallScreen ? AppSizes.paddingMedium : AppSizes.paddingLarge - 4,
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(AppSizes.paddingMedium),
                            decoration: BoxDecoration(
                              color: categoryColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
                            ),
                            child: Icon(
                              categoryIcon,
                              color: categoryColor,
                              size: isSmallScreen ? AppSizes.iconMedium + 8 : AppSizes.iconLarge,
                            ),
                          ),
                          const SizedBox(width: AppSizes.spaceXLarge),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  categorie,
                                  style: AppTextStyles.titleSmall(context).copyWith(
                                    color: categoryColor,
                                  ),
                                ),
                                const SizedBox(height: AppSizes.spaceSmall),
                                Text(
                                  '$nbRecettes recette${nbRecettes > 1 ? 's' : ''}',
                                  style: AppTextStyles.bodySmall(context),
                                ),
                              ],
                            ),
                          ),

                          Icon(
                            Icons.arrow_forward_ios,
                            color: categoryColor,
                            size: AppSizes.spaceXXLarge,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
