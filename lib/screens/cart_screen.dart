import 'package:flutter/material.dart';
import '../models/cart_item.dart';

class PanierScreen extends StatefulWidget {
  final List<CartItem> cartItems;

  const PanierScreen({Key? key, required this.cartItems}) : super(key: key);

  @override
  State<PanierScreen> createState() => _PanierScreenState();
}

class _PanierScreenState extends State<PanierScreen> {
  final double livraisonPrice = 5.0; // Prix de livraison fixe

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    int totalItems = 0;
    double subtotalPrice = 0;

    for (var item in widget.cartItems) {
      totalItems += item.quantity;
      subtotalPrice += item.watch.price * item.quantity;
    }

    double totalPrice = subtotalPrice + livraisonPrice;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF1B153D)),
        title: const Text(
          'Cart',
          style: TextStyle(
            fontFamily: 'Raleway',
            fontWeight: FontWeight.w600,
            color: Color(0xFF1B153D),
          ),
        ),
      ),
      body: widget.cartItems.isEmpty
          ? const Center(
              child: Text(
                'Your cart is empty',
                style: TextStyle(fontFamily: 'Raleway', fontSize: 16),
              ),
            )
          : Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: width * 0.03),
              child: Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: widget.cartItems.length,
                      itemBuilder: (context, index) {
                        final item = widget.cartItems[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 6,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                width: width * 0.22,
                                height: width * 0.22,
                                decoration: BoxDecoration(
                                  color: Colors.grey[200],
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.asset(
                                   
  item.watch.defaultImage, // ou item.watch.imageForColor(selectedColor)
  fit: BoxFit.contain,
)

                                ),
                              ),
                              SizedBox(width: width * 0.04),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.watch.name,
                                      style: TextStyle(
                                        fontFamily: 'Raleway',
                                        fontWeight: FontWeight.w600,
                                        fontSize: width * 0.045,
                                        color: const Color(0xFF1B153D),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '${item.watch.price.toStringAsFixed(2)} €',
                                      style: TextStyle(
                                        fontFamily: 'Raleway',
                                        fontWeight: FontWeight.w500,
                                        fontSize: width * 0.04,
                                        color: Colors.black, // prix article en noir
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            setState(() {
                                              if (item.quantity > 1) {
                                                item.quantity--;
                                              } else {
                                                widget.cartItems.removeAt(index);
                                              }
                                            });
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.all(6),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFE0E0E0),
                                              borderRadius: BorderRadius.circular(8),
                                            ),
                                            child: const Icon(Icons.remove, size: 18),
                                          ),
                                        ),
                                        SizedBox(width: width * 0.02),
                                        Text(
                                          '${item.quantity}',
                                          style: TextStyle(
                                            fontFamily: 'Raleway',
                                            fontWeight: FontWeight.w600,
                                            fontSize: width * 0.045,
                                            color: const Color(0xFF5B41FF),
                                          ),
                                        ),
                                        SizedBox(width: width * 0.02),
                                        GestureDetector(
                                          onTap: () {
                                            setState(() {
                                              item.quantity++;
                                            });
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.all(6),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFE0E0E0),
                                              borderRadius: BorderRadius.circular(8),
                                            ),
                                            child: const Icon(Icons.add, size: 18),
                                          ),
                                        ),
                                        const Spacer(),
                                        GestureDetector(
                                          onTap: () {
                                            setState(() {
                                              widget.cartItems.removeAt(index);
                                            });
                                          },
                                          child: const Icon(
                                            Icons.delete,
                                            color: Colors.redAccent,
                                            size: 24,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  // Total
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(width * 0.04),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, -5),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '$totalItems Article${totalItems > 1 ? "s" : ""}',
                              style: TextStyle(
                                fontFamily: 'Raleway',
                                fontWeight: FontWeight.w600,
                                fontSize: width * 0.045,
                                color: Colors.black, // prix en noir
                              ),
                            ),
                            Text(
                              '${subtotalPrice.toStringAsFixed(2)} €',
                              style: TextStyle(
                                fontFamily: 'Raleway',
                                fontWeight: FontWeight.w500,
                                fontSize: width * 0.045,
                                color: Colors.black, // prix en noir
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Delivery',
                              
                              style: TextStyle(
                                fontFamily: 'Raleway',
                                fontWeight: FontWeight.w500,
                                fontSize: width * 0.04,
                                color: Colors.black, // prix en noir
                              ),
                            ),
                            Text(
                              '${livraisonPrice.toStringAsFixed(2)} €',
                              style: TextStyle(
                                fontFamily: 'Raleway',
                                fontWeight: FontWeight.w500,
                                fontSize: width * 0.04,
                                color: Colors.black, // prix en noir
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 16, thickness: 1),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Total Payment',
                              style: TextStyle(
                                fontFamily: 'Raleway',
                                fontWeight: FontWeight.w700,
                                fontSize: width * 0.05,
                                color: const Color(0xFF1B153D),
                              ),
                            ),
                            Text(
                              '${totalPrice.toStringAsFixed(2)} €',
                              style: TextStyle(
                                fontFamily: 'Raleway',
                                fontWeight: FontWeight.w700,
                                fontSize: width * 0.05,
                                color: const Color(0xFF5B41FF),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          height: height * 0.07,
                          child: ElevatedButton(
                            onPressed: () {
                              // Action pour checkout ou paiement
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF5B41FF),
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            child: Text(
                              'Proceed to Checkout',
                              style: TextStyle(
                                fontFamily: 'Raleway',
                                fontWeight: FontWeight.w600,
                                fontSize: width * 0.045,
                              ),
                            ),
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
}
