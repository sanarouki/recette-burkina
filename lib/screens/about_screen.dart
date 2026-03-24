
import 'package:flutter/material.dart';
import '../data/recettes_data.dart';
import '../constants/app_styles.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final totalRecettes = RecettesData.recettes.length;
    final categories = RecettesData.getCategories();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSizes.paddingXLarge),
              decoration: AppDecorations.gradientOrange(),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: const BoxDecoration(
                      color: AppColors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.restaurant_menu,
                      size: 60,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: AppSizes.spaceXXLarge),
                  Text(
                    'Recettes du Burkina Faso',
                    style: AppTextStyles.titleLarge(context).copyWith(
                      color: AppColors.white,
                      fontSize: 24,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSizes.spaceSmall),
                  Text(
                    'Version 1.0.0',
                    style: AppTextStyles.bodyMedium(context, color: AppColors.white),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(AppSizes.paddingLarge),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionCard(
                    context,
                    icon: Icons.flag,
                    title: 'Notre Mission',
                    content: 'Préserver et valoriser le patrimoine culinaire burkinabè.',
                  ),

                  const SizedBox(height: AppSizes.spaceXLarge),

                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSizes.paddingLarge),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.analytics, color: AppColors.primary),
                              const SizedBox(width: AppSizes.spaceLarge),
                              Text('Nos Chiffres', style: AppTextStyles.titleSmall(context)),
                            ],
                          ),
                          const SizedBox(height: AppSizes.spaceLarge),
                          _buildStatRow(Icons.restaurant, '$totalRecettes', 'Recettes'),
                          const Divider(),
                          _buildStatRow(Icons.category, '${categories.length}', 'Catégories'),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: AppSizes.spaceXXLarge),

                  Center(
                    child: Column(
                      children: [
                        const Text('🇧🇫', style: TextStyle(fontSize: 40)),
                        const SizedBox(height: AppSizes.spaceSmall),
                        Text(
                          'Fier du Burkina Faso',
                          style: AppTextStyles.bodySmall(context).copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: AppSizes.spaceSmall),
                        Text(
                          '© 2026 - UTS L3',
                          style: AppTextStyles.caption(context),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    String? content,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.paddingLarge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: AppColors.primary),
                const SizedBox(width: AppSizes.spaceLarge),
                Expanded(
                  child: Text(title, style: AppTextStyles.titleSmall(context)),
                ),
              ],
            ),
            if (content != null) ...[
              const SizedBox(height: AppSizes.spaceLarge),
              Text(content, style: AppTextStyles.bodyMedium(context)),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildStatRow(IconData icon, String value, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary, size: 24),
          const SizedBox(width: AppSizes.spaceXLarge),
          Expanded(child: Text(label, style: const TextStyle(fontSize: 14))),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}
