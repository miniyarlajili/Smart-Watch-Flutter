// lib/widgets/watch_card.dart
import 'package:flutter/material.dart';
import '../models/watch.dart';

class WatchCard extends StatelessWidget {
  final Watch watch;
  final VoidCallback onTap;

  const WatchCard({
    Key? key,
    required this.watch,
    required this.onTap,
  }) : super(key: key);

  static const Color darkText = Color(0xFF1B153D);
  static const Color mediumGrayText = Color(0xFF737785);
  static const Color primaryPurple = Color(0xFF5B41FF);

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(width * 0.03),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.08),
              spreadRadius: 2,
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image de la montre avec fond de couleur + Hero
            Expanded(
              child: Hero(
                tag: 'watch_hero_${watch.name}', // Tag unique pour animation
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: watch.cardBackgroundColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Image.asset(
                    watch.defaultImage, // <-- Getter pour image par défaut
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            SizedBox(height: width * 0.03),

            // Nom de la montre
            Text(
              watch.name,
              style: TextStyle(
                fontFamily: 'SFProDisplay',
                fontSize: width * 0.045,
                fontWeight: FontWeight.w600,
                color: darkText,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: width * 0.01),

            // Marque de la montre
            Text(
              watch.brand,
              style: TextStyle(
                fontFamily: 'SFProDisplay',
                fontSize: width * 0.035,
                fontWeight: FontWeight.w400,
                color: mediumGrayText,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: width * 0.02),

            // Prix de la montre
            Text(
              '\$${watch.price.toStringAsFixed(2)}',
              style: TextStyle(
                fontFamily: 'SFProDisplay',
                fontSize: width * 0.045,
                fontWeight: FontWeight.w600,
                color: primaryPurple,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
