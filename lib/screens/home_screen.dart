// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:smartwatchs/widgets/product_detail_screen.dart'; // Assurez-vous que ce chemin est correct

import '../data/watches.dart';
import '../models/watch.dart'; // Importez le modèle Watch
import '../widgets/watch_card.dart'; // Assurez-vous que ce chemin est correct

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedBrand = 'Smart Watch'; // "Smart Watch" sélectionné par défaut
  final TextEditingController _searchController = TextEditingController(); // Contrôleur pour le champ de recherche

  // Définition de couleurs et styles pour une meilleure cohérence
  static const Color darkText = Color(0xFF1B153D);
  static const Color mediumGrayText = Color(0xFF737785);
  // static const Color lightGrayBackground = Color(0xFFF8F8F8); // Pas directement utilisé ici, mais peut servir pour watch_card
  static const Color searchHintColor = Color(0xFFB8BCC8);
  static const Color brandBorderColor = Color(0xFFF0F0F0); // Couleur de bordure pour la barre de recherche et les filtres non sélectionnés
  static const Color primaryPurple = Color(0xFF5B41FF); // Couleur pour les éléments actifs

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;

    // Filtrer les montres en fonction de la marque sélectionnée
    final List<Watch> filteredWatches = selectedBrand == 'Smart Watch'
        ? WatchesData.watches // Afficher toutes les montres pour "Smart Watch"
        : WatchesData.watches.where((watch) => watch.brand == selectedBrand).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA), // Couleur de fond du Scaffold
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: width * 0.04), // Espacement initial
            
            // Header (Time and Battery/Signal icons)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.05),
              child: _buildHeader(width),
            ),
            SizedBox(height: width * 0.08), // Espacement après le header (approx 32px sur un 400px de large)
            
            // Title: "Find your suitable watch now."
            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.05),
              child: Text(
                'Find your suitable\nwatch now.',
                style: TextStyle(
                  fontFamily: 'SFProDisplay',
                  fontSize: (width * 0.09).clamp(28.0, 36.0), // Ajusté pour être entre 28 et 36
                  fontWeight: FontWeight.w700, // Bold
                  color: darkText,
                  height: 1.15, // Espacement entre les lignes
                  letterSpacing: -0.5, // Rapproche légèrement les lettres
                ),
              ),
            ),
            SizedBox(height: width * 0.06), // Espacement après le titre (approx 24px sur un 400px de large)
            
            // Search Bar
            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.05),
              child: _buildSearchBar(width),
            ),
            SizedBox(height: width * 0.05), // Espacement après la barre de recherche (approx 20px sur un 400px de large)
            
            // Brand Filters
            _buildBrandFilters(width),
            // SizedBox(height: width * 0.05), // Laissez un espace en bas des filtres si le GridView n'est pas juste en dessous.
            
            // Le reste de votre GridView
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(left: width * 0.05, right: width * 0.05, top: width * 0.05), // Ajouté un top padding ici
                child: GridView.builder(
                  physics: const BouncingScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: width > 600 ? 3 : 2,
                    childAspectRatio: 0.75,
                    crossAxisSpacing: width * 0.04,
                    mainAxisSpacing: width * 0.04,
                  ),
                  itemCount: filteredWatches.length,
                  itemBuilder: (context, index) {
                    return WatchCard(
                      watch: filteredWatches[index],
                      onTap: () {
                        Navigator.push(
                          context,
                        MaterialPageRoute(
                            builder: (context) => ProductDetailScreen(
                              watch: filteredWatches[index],
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper method for Header (Time and Icons)
  Widget _buildHeader(double width) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '9:41',
          style: TextStyle(
            fontFamily: 'SFProDisplay',
            fontSize: width * 0.04, // Ex: 16px sur un width de 400
            fontWeight: FontWeight.w600, // SemiBold
            color: darkText,
          ),
        ),
        Row(
          children: const [
            Icon(Icons.signal_cellular_alt, size: 17, color: darkText),
            SizedBox(width: 4),
            Icon(Icons.wifi, size: 17, color: darkText),
            SizedBox(width: 4),
            Icon(Icons.battery_full, size: 24, color: darkText),
          ],
        ),
      ],
    );
  }

  // Helper method for Search Bar
  Widget _buildSearchBar(double width) {
    final double searchBarHeight = width * 0.12; // Ex: 48px sur un width de 400

    return Row(
      children: [
        Expanded(
          flex: 12, // <- Augmenté pour donner plus de place à la barre
          child: Container(
            height: searchBarHeight,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30), // Rayon de bordure de 16px
              border: Border.all(color: brandBorderColor, width: 1), // Bordure légère
            ),
            child: Row(
              children: [
                const Icon(Icons.search, color: searchHintColor, size: 24),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: const InputDecoration(
                      hintText: 'Search Product',
                      hintStyle: TextStyle(
                        fontFamily: 'SFProDisplay',
                        color: searchHintColor,
                        fontSize: 16,
                        fontWeight: FontWeight.w400, // Regular
                      ),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                    style: const TextStyle(
                      fontFamily: 'SFProDisplay',
                      color: darkText,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                    cursorColor: primaryPurple,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 16), // Espacement entre la barre de recherche et l'icône
        Icon(
           Icons.grid_view, // Icône de 4 carrés avec contours
          size: 28,
          color: darkText, // S'assurer que la couleur est définie
        ),
      ],
    );
  }

  // Helper method for Brand Filters (Horizontal List)
  Widget _buildBrandFilters(double width) {
    return SizedBox(
      height: width * 0.11, // Hauteur globale pour la ligne de filtres
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: width * 0.05),
        itemCount: WatchesData.brands.length,
        itemBuilder: (context, index) {
          final brand = WatchesData.brands[index];
          final isSelected = brand == selectedBrand;
          
          return _buildBrandFilterItem(width, brand, isSelected);
        },
      ),
    );
  }

  // Nouveau helper pour un item de filtre de marque individuel, y compris l'indicateur
  Widget _buildBrandFilterItem(double width, String brand, bool isSelected) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedBrand = brand;
        });
      },
      child: Padding(
        padding: EdgeInsets.only(right: width * 0.08), // Espacement entre les éléments (plus grand ici pour rapprocher les cartes)
        child: Column(
          // --- CORRECTION ICI ---
          // Retiré MainAxisAlignment.center pour que la Column prenne la taille minimale nécessaire
          // et que la ligne soit relative au bas du texte, pas au centre de l'espace alloué.
          crossAxisAlignment: CrossAxisAlignment.start, // S'assure que le texte et la ligne sont alignés à gauche si la colonne est plus large
          mainAxisSize: MainAxisSize.min, // La colonne prendra la hauteur minimale nécessaire
          children: [
            Text(
              brand,
              style: TextStyle(
                fontFamily: 'SFProDisplay',
                color: isSelected ? primaryPurple : mediumGrayText,
                fontSize: width * 0.04, // Taille légèrement ajustée pour les filtres (16px sur 400px)
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500, // SemiBold pour sélectionné, Medium pour non
              ),
            ),
            if (isSelected) // Indicateur de ligne seulement si sélectionné
              Container(
                margin: const EdgeInsets.only(top: 4), // Espacement entre le texte et la ligne
                height: 3, // Hauteur de la ligne
                width: width * 0.08, // Largeur de la ligne (environ 32px sur un width de 400)
                decoration: BoxDecoration(
                  color: primaryPurple,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
          ],
        ),
      ),
    );
  }
}