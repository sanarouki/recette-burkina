
import 'package:flutter/material.dart';
import 'accueil_screen.dart';
import 'menu_screen.dart';
import 'search_screen.dart';
import 'favoris_screen.dart';
import 'about_screen.dart';
import '../constants/app_styles.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isSmallScreen = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        elevation: 2,
        title: Row(
          children: [
            const Icon(Icons.restaurant_menu, size: 28),
            const SizedBox(width: 12),
            Text(
              'Recettes Burkina',
              style: TextStyle(
                fontSize: isSmallScreen ? 18 : 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppColors.white,
          indicatorWeight: 3,
          labelColor: AppColors.white,
          unselectedLabelColor: AppColors.white.withOpacity(0.7),
          labelStyle: TextStyle(
            fontSize: isSmallScreen ? 11 : 13,
            fontWeight: FontWeight.bold,
          ),
          unselectedLabelStyle: TextStyle(
            fontSize: isSmallScreen ? 11 : 13,
            fontWeight: FontWeight.normal,
          ),
          isScrollable: isSmallScreen,
          tabs: const [
            Tab(
              icon: Icon(Icons.home, size: 20),
              text: 'Accueil',
            ),
            Tab(
              icon: Icon(Icons.category, size: 20),
              text: 'Catégories',
            ),
            Tab(
              icon: Icon(Icons.search, size: 20),
              text: 'Recherche',
            ),
            Tab(
              icon: Icon(Icons.favorite, size: 20),
              text: 'Favoris',
            ),
            Tab(
              icon: Icon(Icons.info, size: 20),
              text: 'À Propos',
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          AccueilScreen(),
          MenuScreen(isInHomeScreen: true),
          SearchScreen(),
          FavorisScreen(),
          AboutScreen(),
        ],
      ),
    );
  }
}
