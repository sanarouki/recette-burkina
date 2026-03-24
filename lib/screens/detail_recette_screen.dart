
import 'package:flutter/material.dart';
import '../models/recette.dart';
import '../data/recettes_data.dart';
import '../services/likes_service.dart';
import '../constants/app_styles.dart';

class DetailRecetteScreen extends StatefulWidget {
  final Recette recette;

  const DetailRecetteScreen({super.key, required this.recette});

  @override
  State<DetailRecetteScreen> createState() => _DetailRecetteScreenState();
}

class _DetailRecetteScreenState extends State<DetailRecetteScreen> {
  bool _isLiked = false;
  int _likesCount = 0;

  @override
  void initState() {
    super.initState();
    _loadLikeStatus();
  }

  // CHARGEMENT SIMPLE (SANS ASYNC)
  void _loadLikeStatus() {
    setState(() {
      _isLiked = LikesService.hasUserLiked(widget.recette.nom);
      _likesCount = LikesService.getTotalLikes(widget.recette.nom);
    });
  }

  // TOGGLE LIKE SIMPLE (SANS ASYNC)
  void _toggleLike() {
    if (_isLiked) {
      LikesService.unlikeRecette(widget.recette.nom);
    } else {
      LikesService.likeRecette(widget.recette.nom);
    }
    
    setState(() {
      _isLiked = !_isLiked;
      _likesCount = LikesService.getTotalLikes(widget.recette.nom);
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isLiked 
            ? '❤️ $_likesCount like${_likesCount > 1 ? 's' : ''} !'
            : 'Like retiré'),
        duration: const Duration(seconds: 1),
        backgroundColor: _isLiked ? AppColors.primary : Colors.grey,
      ),
    );
  }

  void _shareRecipe(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Fonctionnalité de partage à venir !'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _showComments(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSizes.radiusXLarge),
        ),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(AppSizes.paddingLarge - 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Commentaires',
              style: AppTextStyles.titleSmall(context),
            ),
            const SizedBox(height: AppSizes.spaceXXLarge),
            Text(
              'Aucun commentaire pour le moment.',
              style: AppTextStyles.bodyMedium(context).copyWith(
                color: AppColors.grey,
              ),
            ),
            const SizedBox(height: AppSizes.spaceXXLarge),
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.close),
              label: const Text('Fermer'),
              style: AppButtonStyles.primary(context),
            ),
          ],
        ),
      ),
    );
  }

  List<Recette> _getAutresRecettes() {
    return RecettesData.getRecettesByCategorie(widget.recette.categorie)
        .where((r) => r.nom != widget.recette.nom)
        .take(3)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 900;
    final autresRecettes = _getAutresRecettes();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(widget.recette.nom),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        elevation: 0,
      ),
      body: isSmallScreen
          ? _buildMobileLayout(context, autresRecettes)
          : _buildDesktopLayout(context, autresRecettes),
    );
  }

  Widget _buildMobileLayout(BuildContext context, List<Recette> autresRecettes) {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildMainContent(context, true),
          if (autresRecettes.isNotEmpty) 
            _buildAutresRecettes(context, autresRecettes, true),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context, List<Recette> autresRecettes) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 7,
          child: SingleChildScrollView(
            child: _buildMainContent(context, false),
          ),
        ),

        if (autresRecettes.isNotEmpty)
          Expanded(
            flex: 3,
            child: Container(
              color: AppColors.white,
              child: SingleChildScrollView(
                child: _buildAutresRecettes(context, autresRecettes, false),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildMainContent(BuildContext context, bool isSmall) {
    return Container(
      margin: EdgeInsets.all(isSmall ? AppSizes.marginMedium : AppSizes.marginLarge),
      decoration: AppDecorations.card(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(AppSizes.radiusMedium),
            ),
            child: widget.recette.image != null
                ? Image.asset(
                    widget.recette.image!,
                    width: double.infinity,
                    height: isSmall ? AppSizes.imageHero : AppSizes.imageHeroLarge,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: double.infinity,
                        height: isSmall ? AppSizes.imageHero : AppSizes.imageHeroLarge,
                        color: AppColors.background,
                        child: const Icon(
                          Icons.restaurant, 
                          size: AppSizes.iconXLarge,
                        ),
                      );
                    },
                  )
                : Container(
                    width: double.infinity,
                    height: isSmall ? AppSizes.imageHero : AppSizes.imageHeroLarge,
                    color: AppColors.background,
                    child: const Icon(
                      Icons.restaurant, 
                      size: AppSizes.iconXLarge,
                    ),
                  ),
          ),

          Padding(
            padding: const EdgeInsets.all(AppSizes.paddingLarge - 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Titre et bouton like
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        widget.recette.nom,
                        style: AppTextStyles.titleSmall(context).copyWith(
                          fontSize: isSmall ? 20 : 24,
                        ),
                      ),
                    ),
                    
                    // Bouton like
                    GestureDetector(
                      onTap: _toggleLike,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSizes.paddingMedium - 4,
                          vertical: 6,
                        ),
                        decoration: AppDecorations.badge(
                          color: _isLiked 
                              ? AppColors.primaryLight.withOpacity(0.2)
                              : Colors.grey.shade100,
                          borderColor: _isLiked 
                              ? AppColors.primary 
                              : Colors.grey.shade300,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              _isLiked ? Icons.favorite : Icons.favorite_border,
                              color: _isLiked ? AppColors.primary : Colors.grey.shade600,
                              size: 22,
                            ),
                            if (_likesCount > 0) ...[
                              const SizedBox(width: 6),
                              Text(
                                '$_likesCount',
                                style: TextStyle(
                                  color: _isLiked ? AppColors.primary : Colors.grey.shade700,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: AppSizes.spaceSmall),

                Text(
                  'Par Recettes Burkina',
                  style: AppTextStyles.bodySmall(context),
                ),

                const SizedBox(height: AppSizes.spaceXLarge),

                // Boutons Comment et Share
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _showComments(context),
                        icon: const Icon(Icons.comment_outlined, size: 18),
                        label: const Text('Comment'),
                        style: AppButtonStyles.outlined(context),
                      ),
                    ),
                    const SizedBox(width: AppSizes.spaceLarge),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _shareRecipe(context),
                        icon: const Icon(Icons.share_outlined, size: 18),
                        label: const Text('Share'),
                        style: AppButtonStyles.outlined(context),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: AppSizes.spaceXXLarge),
                const Divider(),
                const SizedBox(height: AppSizes.spaceXXLarge),

                // Ingrédients
                Text(
                  'Ingrédients',
                  style: AppTextStyles.titleSmall(context).copyWith(
                    color: AppColors.primaryDark,
                  ),
                ),
                const SizedBox(height: AppSizes.spaceLarge),
                ...widget.recette.ingredients.asMap().entries.map((entry) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: AppSizes.spaceMedium),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 24,
                          height: 24,
                          decoration: const BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              '${entry.key + 1}',
                              style: AppTextStyles.badge,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSizes.spaceLarge),
                        Expanded(
                          child: Text(
                            entry.value,
                            style: AppTextStyles.bodyMedium(context),
                          ),
                        ),
                      ],
                    ),
                  );
                }),

                const SizedBox(height: AppSizes.paddingLarge),
                const Divider(),
                const SizedBox(height: AppSizes.spaceXXLarge),

                // Préparation
                Text(
                  'Préparation',
                  style: AppTextStyles.titleSmall(context).copyWith(
                    color: AppColors.primaryDark,
                  ),
                ),
                const SizedBox(height: AppSizes.spaceLarge),
                ...widget.recette.instructions.asMap().entries.map((entry) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: AppSizes.spaceXLarge),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 28,
                          height: 28,
                          decoration: const BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              '${entry.key + 1}',
                              style: AppTextStyles.badge.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSizes.spaceLarge),
                        Expanded(
                          child: Text(
                            entry.value,
                            style: AppTextStyles.bodyMedium(context),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAutresRecettes(
      BuildContext context, List<Recette> recettes, bool isSmall) {
    return Container(
      padding: EdgeInsets.all(
        isSmall ? AppSizes.paddingMedium : AppSizes.paddingLarge - 4,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Autres recettes',
            style: AppTextStyles.titleSmall(context).copyWith(
              fontSize: 16,
              color: AppColors.primaryDark,
            ),
          ),
          const SizedBox(height: AppSizes.spaceXLarge),
          ...recettes.map((r) {
            return InkWell(
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailRecetteScreen(recette: r),
                  ),
                );
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: AppSizes.spaceLarge),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
                      child: r.image != null
                          ? Image.asset(
                              r.image!,
                              width: AppSizes.imageSmall,
                              height: AppSizes.imageSmall,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  width: AppSizes.imageSmall,
                                  height: AppSizes.imageSmall,
                                  color: AppColors.background,
                                  child: const Icon(
                                    Icons.restaurant, 
                                    size: AppSizes.iconMedium,
                                  ),
                                );
                              },
                            )
                          : Container(
                              width: AppSizes.imageSmall,
                              height: AppSizes.imageSmall,
                              color: AppColors.background,
                              child: const Icon(
                                Icons.restaurant, 
                                size: AppSizes.iconMedium,
                              ),
                            ),
                    ),
                    const SizedBox(width: AppSizes.spaceLarge),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            r.nom,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: AppSizes.spaceSmall),
                          Text(
                            'Par Recettes Burkina',
                            style: AppTextStyles.caption(context),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
