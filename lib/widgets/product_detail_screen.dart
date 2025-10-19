import 'package:flutter/material.dart';
import 'package:smartwatchs/screens/cart_screen.dart';
import '../models/watch.dart';
import '../models/cart_item.dart';

class ProductDetailScreen extends StatefulWidget {
  final Watch watch;

  const ProductDetailScreen({Key? key, required this.watch}) : super(key: key);

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen>
    with TickerProviderStateMixin {
  int selectedColorIndex = 0;
  bool isDetailsSelected = true;
  bool isFavorite = false;

  List<CartItem> cartItems = [];
  final GlobalKey _cartKey = GlobalKey();

  Color getColorFromName(String colorName) {
    switch (colorName.toLowerCase()) {
      case 'silver':
        return const Color(0xFFC0C0C0);
      case 'bright orange':
        return const Color(0xFFFF6F00);
      case 'starlight':
        return const Color(0xFFF0E6D2);
      case 'black':
        return Colors.black;
      case 'white':
        return Colors.white;
      case 'blue':
        return Colors.blue;
      default:
        return const Color.fromARGB(255, 207, 142, 164);
    }
  }

  void _runAddToCartAnimation(GlobalKey imageKey) {
    final overlay = Overlay.of(context);
    if (overlay == null) return;

    RenderBox imageBox = imageKey.currentContext!.findRenderObject() as RenderBox;
    final imagePosition = imageBox.localToGlobal(Offset.zero);

    RenderBox? cartBox = _cartKey.currentContext?.findRenderObject() as RenderBox?;
    final cartPosition = cartBox != null
        ? cartBox.localToGlobal(Offset.zero)
        : Offset(imagePosition.dx + 200, imagePosition.dy - 300);

    OverlayEntry entry = OverlayEntry(
      builder: (context) => _FlyingImage(
        imagePath: widget.watch.colorImages.values.elementAt(selectedColorIndex),
        startPosition: imagePosition,
        endPosition: cartPosition,
      ),
    );

    overlay.insert(entry);
    Future.delayed(const Duration(milliseconds: 800), () => entry.remove());
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    final colorNames = widget.watch.colorImages.keys.toList();
    final currentImage = widget.watch.colorImages.values.elementAt(selectedColorIndex);
    final GlobalKey imageKey = GlobalKey();

    // Couleur de fond uniforme pour toutes les sections du haut de l'écran
    const Color unifiedLightGrey = Color(0xFFF0F0F0); // Ou Color.fromARGB(255, 246, 246, 246) si vous préférez

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          _CustomAppBar(width: width, cartKey: _cartKey, backgroundColor: unifiedLightGrey), // Pass the color
          Container(
            color: unifiedLightGrey, // Utilisation de la couleur unifiée
            padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: height * 0.01),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.arrow_back, size: 24, color: Color(0xFF1B153D)),
                ),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      isFavorite = !isFavorite;
                    });
                  },
                  child: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                    size: 28,
                    color: isFavorite ? Colors.red : const Color(0xFF1B153D),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              key: imageKey,
              width: double.infinity,
              height: double.infinity,
              decoration: const BoxDecoration(
                color: unifiedLightGrey, // Utilisation de la couleur unifiée pour le fond de l'image
              ),
              child: Center(
                child: Hero(
                  tag: 'watch_hero_${widget.watch.name}',
                  child: Image.asset(currentImage, fit: BoxFit.fill),
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: height * 0.02),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                3,
                (index) => Container(
                  width: index == 0 ? 24.0 : 8.0,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    color: index == 0 ? const Color(0xFF5B41FF) : const Color(0xFFE0E0E0),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: SingleChildScrollView(
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(width * 0.06),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 🔥 Nom du produit + Rating
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.watch.name,
                                style: TextStyle(
                                  // fontFamily: 'Raleway', // Si vous décommentez, assurez-vous que la police est bien définie
                                  fontSize: width * 0.072,
                                  fontWeight: FontWeight.w900, // ✅ Très gras
                                  color: const Color(0xFF1B153D),
                                  letterSpacing: 0.5, // Optionnel: meilleure lisibilité
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '(With solo loop)',
                                style: TextStyle(
                                  fontFamily: 'Raleway',
                                  fontSize: width * 0.035,
                                  color: const Color(0xFF737785),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF8F8F8),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.star_rounded, color: Color(0xFFFFB800), size: 18),
                              const SizedBox(width: 4),
                              Text(
                                "4.9",
                                style: TextStyle(
                                  fontFamily: 'Raleway',
                                  fontSize: width * 0.04,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xFF1B153D),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: height * 0.025),
                    Text(
                      'Colors',
                      style: TextStyle(
                        fontSize: width * 0.045,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF1B153D),
                      ),
                    ),
                    SizedBox(height: height * 0.015),

                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: List.generate(
                          colorNames.length,
                          (index) {
                            final circleColor = getColorFromName(colorNames[index]);
                            return _colorOption(index, circleColor, colorNames[index]);
                          },
                        ),
                      ),
                    ),

                    SizedBox(height: height * 0.025),
                    Row(
                      children: [
                        _tabOption('Details', isDetailsSelected, () {
                          setState(() => isDetailsSelected = true);
                        }),
                        SizedBox(width: width * 0.08),
                        _tabOption('Review', !isDetailsSelected,
                            !isDetailsSelected
                                ? () {
                                    setState(() => isDetailsSelected = false);
                                  }
                                : null),
                      ],
                    ),
                    SizedBox(height: height * 0.02),
                    Text(
                      "The aluminium case is lightweight and made from 100 percent recycled aerospace grade alloy.",
                      style: TextStyle(
                        fontSize: width * 0.04,
                        color: const Color.fromARGB(255, 159, 159, 167),
                        height: 1.6,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: height * 0.025),

                    // 🔥 Bouton Add to Cart
                    SizedBox(
                      width: double.infinity,
                      height: height * 0.07,
                      child: ElevatedButton(
                        onPressed: () {
                          final existingIndex = cartItems.indexWhere(
                              (item) => item.watch.name == widget.watch.name);
                          if (existingIndex >= 0) {
                            setState(() {
                              cartItems[existingIndex].quantity += 1;
                            });
                          } else {
                            setState(() {
                              cartItems.add(CartItem(watch: widget.watch, quantity: 1));
                            });
                          }

                          _runAddToCartAnimation(imageKey);

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => PanierScreen(cartItems: cartItems),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF5B41FF),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.shopping_cart_outlined, size: 22),
                            const SizedBox(width: 12),
                            Text(
                              'Add to Cart | \$${widget.watch.price.toStringAsFixed(2)}',
                              style: TextStyle(
                                fontFamily: 'Raleway',
                                fontSize: width * 0.04,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: height * 0.03),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _colorOption(int index, Color circleColor, String label) {
    final width = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: () => setState(() => selectedColorIndex = index),
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: selectedColorIndex == index ? Colors.white : const Color(0xFFF8F8F8),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selectedColorIndex == index
                ? const Color(0xFF5B41FF)
                : const Color(0xFFE0E0E0),
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                color: circleColor,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  )
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Raleway',
                fontSize: width * 0.038,
                fontWeight: FontWeight.w500,
                color: selectedColorIndex == index
                    ? const Color(0xFF5B41FF)
                    : const Color(0xFF737785),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tabOption(String label, bool selected, VoidCallback? onTapCallback) {
    final width = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: onTapCallback,
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Raleway',
              fontSize: width * 0.04,
              fontWeight: FontWeight.w900,
              color: selected
                  ? const Color(0xFF5B41FF)
                  : (onTapCallback != null
                      ? const Color(0xFF1B153D)
                      : const Color(0xFFAAAAAA)),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 3,
            width: 50,
            decoration: BoxDecoration(
              color: selected ? const Color(0xFF5B41FF) : Colors.transparent,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }
}

// Flying Image Animation
class _FlyingImage extends StatefulWidget {
  final String imagePath;
  final Offset startPosition;
  final Offset endPosition;

  const _FlyingImage({
    Key? key,
    required this.imagePath,
    required this.startPosition,
    required this.endPosition,
  }) : super(key: key);

  @override
  State<_FlyingImage> createState() => _FlyingImageState();
}

class _FlyingImageState extends State<_FlyingImage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<Offset> _animation;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    _animation = Tween<Offset>(begin: widget.startPosition, end: widget.endPosition)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
    _scale = Tween<double>(begin: 1.0, end: 0.3)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) => Positioned(
        left: _animation.value.dx,
        top: _animation.value.dy,
        child: Transform.scale(
          scale: _scale.value,
          child: Image.asset(widget.imagePath, width: 60, height: 60),
        ),
      ),
    );
  }
}

// Custom AppBar
class _CustomAppBar extends StatelessWidget {
  final double width;
  final GlobalKey cartKey;
  final Color backgroundColor; // Ajoutez ce paramètre

  const _CustomAppBar({
    Key? key,
    required this.width,
    required this.cartKey,
    this.backgroundColor = const Color(0xFFF0F0F0), // Définit une couleur par défaut
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor, // Utilise la couleur de fond passée en paramètre
      // Ajouter un Padding en haut du contenu de l'AppBar
      // pour pousser l'heure et les icônes légèrement vers le bas.
      // Le padding de 10 vertical est déjà présent, on va augmenter légèrement.
      padding: EdgeInsets.only(
        left: width * 0.05,
        right: width * 0.05,
        top: MediaQuery.of(context).padding.top + 8, // Padding au-dessus de la barre de statut + un peu plus
        bottom: 10,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '9:41',
            style: TextStyle(
              fontFamily: 'SFProDisplay',
              fontSize: width * 0.04,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF1B153D),
            ),
          ),
          Row(
            children: const [
              Icon(Icons.signal_cellular_alt, size: 18, color: Color(0xFF1B153D)),
              SizedBox(width: 4),
              Icon(Icons.wifi, size: 18, color: Color(0xFF1B153D)),
              SizedBox(width: 4),
            ],
          ),
        ],
      ),
    );
  }
}