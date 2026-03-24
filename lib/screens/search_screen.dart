
import 'package:flutter/material.dart';
import '../constants/app_styles.dart';
import '../data/recettes_data.dart';
import '../models/recette.dart';
import 'detail_recette_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String _searchQuery = '';
  String? _selectedCategory;

  List<Recette> _getFilteredRecettes() {
    List<Recette> recettes = RecettesData.recettes;

    if (_selectedCategory != null && _selectedCategory!.isNotEmpty) {
      recettes = recettes.where((r) => r.categorie == _selectedCategory).toList();
    }

    if (_searchQuery.isNotEmpty) {
      recettes = recettes.where((r) {
        return r.nom.toLowerCase().contains(_searchQuery.toLowerCase()) ||
               r.description.toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }

    return recettes;
  }

  @override
  Widget build(BuildContext context) {
    final filteredRecettes = _getFilteredRecettes();
    final categories = RecettesData.getCategories();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(AppSizes.paddingLarge),
            color: AppColors.white,
            child: Column(
              children: [
                TextField(
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Rechercher une recette...',
                    prefixIcon: const Icon(Icons.search, color: AppColors.primary),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      FilterChip(
                        label: const Text('Toutes'),
                        selected: _selectedCategory == null,
                        onSelected: (selected) {
                          setState(() {
                            _selectedCategory = null;
                          });
                        },
                      ),
                      const SizedBox(width: 8),
                      ...categories.map((cat) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            label: Text(cat),
                            selected: _selectedCategory == cat,
                            onSelected: (selected) {
                              setState(() {
                                _selectedCategory = selected ? cat : null;
                              });
                            },
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: filteredRecettes.isEmpty
                ? const Center(child: Text('Aucune recette trouvée'))
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filteredRecettes.length,
                    itemBuilder: (context, index) {
                      final recette = filteredRecettes[index];
                      return Card(
                        child: ListTile(
                          leading: const Icon(Icons.restaurant),
                          title: Text(recette.nom),
                          subtitle: Text(recette.categorie),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DetailRecetteScreen(recette: recette),
                              ),
                            );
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
