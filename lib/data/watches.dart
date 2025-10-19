// lib/data/watches.dart
import 'package:flutter/material.dart';
import '../models/watch.dart';

class WatchesData {
  static const List<String> brands = [
    'Smart Watch',
    'Apple',
    'Samsung',
    'Xiaomi',
    'Huawei'
  ];

  static final List<Watch> watches = [
    Watch(
      id: 'w1',
      name: 'Apple Watch SE',
      brand: 'Apple',
      price: 349.99,
      cardBackgroundColor: const Color(0xFFFFDAB9),
      colorImages: {
        'Bright Orange': 'assets/images/BrightOrangeapple.png',
         
        'silver': 'assets/images/applewatchsilver.png',
        
       
        'Starlight': 'assets/images/Amaziftnoir.png',
      },
    ),
    Watch(
      id: 'w2',
      name: 'Galaxy Watch 4',
      brand: 'Samsung',
      price: 249.99,
      cardBackgroundColor: const Color(0xFFFFF0DB),
      colorImages: {
        'Silver': 'assets/images/image2.png',
        'Bright Orange': 'assets/images/image2.png',
        'Starlight': 'assets/images/image2.png',
      },
    ),
    Watch(
      id: 'w3',
      name: 'Amazfit GTS 2',
      brand: 'Amazfit',
      price: 199.99,
      cardBackgroundColor: const Color.fromARGB(255, 250, 241, 240),
      colorImages: {
        'Pink': 'assets/images/amaziftpink.png',
        'White': 'assets/images/amaziftblanc.png',
        'Black': 'assets/images/Amaziftnoir.png',
        
      },
    ),
    Watch(
      id: 'w4',
      name: 'Galaxy Watch 7',
      brand: 'Samsung',
      price: 279.99,
      cardBackgroundColor: const Color(0xFFF5E6DA),
      colorImages: {
        'Starlight': 'assets/images/starlight.png',
        'Bright Orange': 'assets/images/Brigthorange.png',
        'Silver': 'assets/images/silver.png',
        
        
      },
    ),
    // Ajoutez d'autres montres ici si nécessaire
  ];
}
