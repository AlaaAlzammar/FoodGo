import 'package:my_project/features/auth/data/user_model.dart';
import 'package:my_project/features/cart/data/cart_model.dart';
import 'package:my_project/features/home/data/models/product_model.dart';
import 'package:my_project/features/home/data/models/topping_model.dart';

/// Sample data used when the backend API can't be reached, so the app
/// stays fully usable as a demo (products, toppings, cart and profile).
class DemoData {
  DemoData._();

  /// Token saved when the user signs in with the demo account.
  static const String demoToken = 'demo';

  static final UserModel user = UserModel(
    name: 'Demo User',
    email: 'demo@foodgo.app',
    address: 'Gaza, Palestine',
    token: demoToken,
  );

  static final List<ProductModel> products = [
    ProductModel(id: 1, name: 'Cheeseburger', desc: "Wendy's Burger", image: 'assets/pngwing 12.png', price: '12.5', rate: '4.9'),
    ProductModel(id: 2, name: 'Hamburger', desc: 'Veggie Burger', image: 'assets/image 2.png', price: '10.0', rate: '4.7'),
    ProductModel(id: 3, name: 'Cheeseburger', desc: 'Chicken Burger', image: 'assets/image 2.png', price: '14.0', rate: '4.4'),
    ProductModel(id: 4, name: 'Double Burger', desc: 'Fried Chicken Burger', image: 'assets/pngwing 12.png', price: '18.9', rate: '4.8'),
    ProductModel(id: 5, name: 'Classic Burger', desc: 'Beef & Cheddar', image: 'assets/pngwing 12.png', price: '11.0', rate: '4.6'),
    ProductModel(id: 6, name: 'Tower Burger', desc: 'Triple Beef Stack', image: 'assets/image 2.png', price: '21.5', rate: '4.9'),
  ];

  static final List<ToppingModel> toppings = [
    ToppingModel(id: 1, name: 'Tomato', image: 'assets/Group 31.png'),
    ToppingModel(id: 2, name: 'Onions', image: 'icon:onion'),
    ToppingModel(id: 3, name: 'Pickles', image: 'icon:pickles'),
    ToppingModel(id: 4, name: 'Bacon', image: 'icon:bacon'),
    ToppingModel(id: 5, name: 'Cheese', image: 'icon:cheese'),
  ];

  static final List<ToppingModel> sideOptions = [
    ToppingModel(id: 1, name: 'Fries', image: 'icon:fries'),
    ToppingModel(id: 2, name: 'Salad', image: 'icon:salad'),
    ToppingModel(id: 3, name: 'Drink', image: 'icon:drink'),
    ToppingModel(id: 4, name: 'Rings', image: 'icon:rings'),
  ];

  // ---- In-memory demo cart ----
  static final List<CartItemModel> _cart = [];
  static int _nextItemId = 1;

  static ProductModel? productById(int id) {
    for (final p in products) {
      if (p.id == id) return p;
    }
    return null;
  }

  static void addToCart(CartRequestModel request) {
    for (final item in request.items) {
      final product = productById(item.productId);
      if (product == null) continue;
      _cart.add(
        CartItemModel(
          itemId: _nextItemId++,
          productId: product.id,
          name: product.name,
          image: product.image,
          qty: item.qty,
          price: product.price,
          spicy: item.spicy,
        ),
      );
    }
  }

  static void removeFromCart(int itemId) {
    _cart.removeWhere((e) => e.itemId == itemId);
  }

  static GetCartResponse cart() {
    final total = _cart.fold<double>(
      0,
      (sum, e) => sum + (double.tryParse(e.price) ?? 0) * e.qty,
    );
    return GetCartResponse(
      code: 200,
      message: 'Demo cart',
      cartDate: CartData(
        id: 1,
        totalPrice: total.toStringAsFixed(2),
        items: List.of(_cart),
      ),
    );
  }

  static List<ProductModel> search(String name) => products
      .where((p) => p.name.toLowerCase().contains(name.toLowerCase()))
      .toList();
}
