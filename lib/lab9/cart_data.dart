import 'cart_item.dart';

List<CartItem> cartItems = [];

void addToCart(Map product) {
  final index = cartItems.indexWhere((e) => e.id == product['id']);

  if (index >= 0) {
    cartItems[index].quantity++;
  } else {
    cartItems.add(
      CartItem(
        id: product['id'],
        title: product['title'],
        image: product['image'],
        price: product['price'].toDouble(),
      ),
    );
  }
}

double getTotalPrice() {
  double total = 0;
  for (var item in cartItems) {
    total += item.price * item.quantity;
  }
  return total;
}
