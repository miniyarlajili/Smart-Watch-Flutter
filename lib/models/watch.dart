import 'dart:ui';

class Watch {
  final String id;
  final String name;
  final String brand;
  final double price;
  final Color cardBackgroundColor;
  final Map<String, String> colorImages; // clé : couleur, valeur : image

  Watch({
    required this.id,
    required this.name,
    required this.brand,
    required this.price,
    required this.cardBackgroundColor,
    required this.colorImages,
  });

  // Getter pratique pour l'image par défaut (première couleur)
  String get defaultImage => colorImages.values.first;
}
