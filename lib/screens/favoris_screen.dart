
import 'package:flutter/material.dart';
import '../data/recettes_data.dart';
import '../services/likes_service.dart';
import '../models/recette.dart';
import 'detail_recette_screen.dart';
import '../constants/app_styles.dart';

class FavorisScreen extends StatefulWidget {
  const FavorisScreen({super.key});

  @override
  State<FavorisScreen> createState() => _FavorisScreenState();
}

class _FavorisScreenState extends State<FavorisScreen> {
  List<Recette> _getFavoriteRecettes() {
    final likedNames = LikesService.getUserLikedRecettes();
    return RecettesData.recettes
        .where((r) => likedNames.contains(r.nom))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final favoriteRecettes = _getFavoriteRecettes();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: favoriteRecettes.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 100,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(height: AppSizes.spaceXXLarge),
                  Text(
                    'Aucun favori',
                    style: AppTextStyles.titleMedium(context).copyWith(
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: AppSizes.spaceLarge),
                  Text(
                    'Likez des recettes pour les retrouver ici',
                    style: AppTextStyles.bodyMedium(context).copyWith(
                      color: Colors.grey.shade500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            )
          : Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppSizes.paddingLarge),
                  color: AppColors.white,
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.favorite, color: AppColors.primary, size: 28),
                          const SizedBox(width: AppSizes.spaceMedium),
                          Text(
                            'Mes Recettes Préférées',
                            style: AppTextStyles.titleMedium(context, color: AppColors.primaryDark),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSizes.spaceSmall),
                      Text(
                        '${favoriteRecettes.length} recette${favoriteRecettes.length > 1 ? 's' : ''}',
                        style: AppTextStyles.bodyMedium(context),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(AppSizes.paddingMedium),
                    itemCount: favoriteRecettes.length,
                    itemBuilder: (context, index) {
                      final recette = favoriteRecettes[index];
                      final likesCount = LikesService.getTotalLikes(recette.nom);

                      return Card(
                        margin: const EdgeInsets.only(bottom: AppSizes.marginMedium),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(AppSizes.paddingMedium),
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
                            child: recette.image != null
                                ? Image.asset(
                                    recette.image!,
                                    width: 70,
                                    height: 70,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        width: 70,
                                        height: 70,
                                        color: AppColors.background,
                                        child: const Icon(Icons.restaurant, size: 30),
                                      );
                                    },
                                  )
                                : Container(
                                    width: 70,
                                    height: 70,
                                    color: AppColors.background,
                                    child: const Icon(Icons.restaurant, size: 30),
                                  ),
                          ),
                          title: Text(
                            recette.nom,
                            style: AppTextStyles.titleSmall(context).copyWith(fontSize: 15),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.favorite,
                                    size: 14,
                                    color: AppColors.primary,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '$likesCount like${likesCount > 1 ? 's' : ''}',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Text(
                                    recette.categorie,
                                    style: TextStyle(
                                      color: AppUtils.getCategoryColor(recette.categorie),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DetailRecetteScreen(recette: recette),
                              ),
                            ).then((_) {
                              setState(() {});
                            });
                          },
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
