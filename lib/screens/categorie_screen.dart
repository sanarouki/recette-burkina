
import 'package:flutter/material.dart';
import '../data/recettes_data.dart';
import 'detail_recette_screen.dart';
import '../constants/app_styles.dart';

class CategorieScreen extends StatelessWidget {
  final String categorie;

  const CategorieScreen({super.key, required this.categorie});

  @override
  Widget build(BuildContext context) {
    final recettes = RecettesData.getRecettesByCategorie(categorie);
    final isSmallScreen = AppUtils.isSmallScreen(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(categorie),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(AppUtils.getResponsivePadding(context)),
        itemCount: recettes.length,
        itemBuilder: (context, index) {
          final recette = recettes[index];

          return Card(
            margin: const EdgeInsets.only(bottom: AppSizes.marginMedium),
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
            ),
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        DetailRecetteScreen(recette: recette),
                  ),
                );
              },
              borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.paddingMedium),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
                      child: recette.image != null
                          ? Image.asset(
                              recette.image!,
                              width: isSmallScreen ? AppSizes.imageCard : AppSizes.imageLarge,
                              height: isSmallScreen ? AppSizes.imageCard : AppSizes.imageLarge,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  width: isSmallScreen ? AppSizes.imageCard : AppSizes.imageLarge,
                                  height: isSmallScreen ? AppSizes.imageCard : AppSizes.imageLarge,
                                  decoration: BoxDecoration(
                                    color: AppColors.background,
                                    borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
                                  ),
                                  child: Icon(
                                    Icons.restaurant,
                                    size: AppSizes.iconLarge,
                                    color: Colors.grey.shade400,
                                  ),
                                );
                              },
                            )
                          : Container(
                              width: isSmallScreen ? AppSizes.imageCard : AppSizes.imageLarge,
                              height: isSmallScreen ? AppSizes.imageCard : AppSizes.imageLarge,
                              decoration: BoxDecoration(
                                color: AppColors.background,
                                borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
                              ),
                              child: Icon(
                                Icons.restaurant,
                                size: AppSizes.iconLarge,
                                color: Colors.grey.shade400,
                              ),
                            ),
                    ),

                    const SizedBox(width: AppSizes.spaceXLarge),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            recette.nom,
                            style: AppTextStyles.titleSmall(context).copyWith(
                              fontSize: isSmallScreen ? 16 : 18,
                            ),
                          ),
                          const SizedBox(height: AppSizes.spaceSmall),

                          Text(
                            'Par Recettes Burkina',
                            style: AppTextStyles.caption(context),
                          ),

                          const SizedBox(height: AppSizes.spaceLarge),

                          Text(
                            recette.description,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.bodyMedium(context).copyWith(
                              color: Colors.grey.shade700,
                            ),
                          ),

                          const SizedBox(height: AppSizes.spaceLarge),

                          Row(
                            children: [
                              Icon(
                                Icons.schedule,
                                size: 14,
                                color: Colors.grey.shade600,
                              ),
                              const SizedBox(width: AppSizes.spaceSmall),
                              Text(
                                recette.tempsPreparation,
                                style: AppTextStyles.bodySmall(context),
                              ),
                              const SizedBox(width: AppSizes.spaceLarge),
                              Icon(
                                Icons.people,
                                size: 14,
                                color: Colors.grey.shade600,
                              ),
                              const SizedBox(width: AppSizes.spaceSmall),
                              Text(
                                '${recette.portions} pers.',
                                style: AppTextStyles.bodySmall(context),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    Icon(
                      Icons.arrow_forward_ios,
                      size: AppSizes.iconSmall,
                      color: Colors.grey.shade400,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
