import 'package:smartwatchs/models/watch.dart';

class CartItem {
  final Watch watch;
  int quantity;

  CartItem({required this.watch, this.quantity = 1});
}
