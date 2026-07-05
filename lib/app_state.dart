import 'package:flutter/material.dart';

class MenuProduct {
  const MenuProduct({
    required this.id,
    required this.name,
    required this.category,
    required this.origin,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.tag,
  });

  final String id;
  final String name;
  final String category;
  final String origin;
  final String description;
  final double price;
  final String imageUrl;
  final String tag;
}

class CartLineItem {
  CartLineItem({required this.product, this.quantity = 1});

  final MenuProduct product;
  int quantity;

  double get lineTotal => product.price * quantity;
}

class AppState extends ChangeNotifier {
  final List<MenuProduct> catalog = const [
    MenuProduct(
      id: 'macaron-box',
      name: 'French Macaron Box',
      category: 'Desserts',
      origin: 'Paris',
      description: 'A pastel assortment of delicate almond shells with silky fillings.',
      price: 28,
      imageUrl: 'https://images.unsplash.com/photo-1511910849309-0dffb8785146?auto=format&fit=crop&w=1200&q=80',
      tag: 'Best Seller',
    ),
    MenuProduct(
      id: 'velvet-cake',
      name: 'Pink Velvet Cake',
      category: 'Cakes',
      origin: 'American Classic',
      description: 'Velvety sponge layered with whipped cream and berry glaze.',
      price: 54,
      imageUrl: 'https://images.unsplash.com/photo-1562440499-64c9a111f713?auto=format&fit=crop&w=1200&q=80',
      tag: 'Signature',
    ),
    MenuProduct(
      id: 'cupcake-tower',
      name: 'Cupcake Tower',
      category: 'Cupcakes',
      origin: 'London',
      description: 'Elegant cupcakes finished with floral piping and gold dust.',
      price: 42,
      imageUrl: 'https://images.unsplash.com/photo-1576618148400-f54bed99fcfd?auto=format&fit=crop&w=1200&q=80',
      tag: 'Party Pick',
    ),
    MenuProduct(
      id: 'croissant-set',
      name: 'Butter Croissant Set',
      category: 'Breakfast',
      origin: 'France',
      description: 'Flaky, buttery croissants with a warm bakery finish.',
      price: 18,
      imageUrl: 'https://images.unsplash.com/photo-1555507036-ab1f4038808a?auto=format&fit=crop&w=1200&q=80',
      tag: 'Fresh Out',
    ),
    MenuProduct(
      id: 'matcha-roll',
      name: 'Matcha Swiss Roll',
      category: 'Desserts',
      origin: 'Japan',
      description: 'Light sponge roll with matcha cream and a soft earthy sweetness.',
      price: 34,
      imageUrl: 'https://images.unsplash.com/photo-1602351447937-745cb720612f?auto=format&fit=crop&w=1200&q=80',
      tag: 'Trendy',
    ),
    MenuProduct(
      id: 'box-of-sweets',
      name: 'Celebration Sweet Box',
      category: 'Gift Box',
      origin: 'Dubai',
      description: 'A luxury gift box filled with curated mini pastries and treats.',
      price: 62,
      imageUrl: 'https://images.unsplash.com/photo-1511910849309-0dffb8785146?auto=format&fit=crop&w=1200&q=80',
      tag: 'Luxury',
    ),
  ];

  final List<CartLineItem> cart = [];

  int get totalItems => cart.fold<int>(0, (sum, item) => sum + item.quantity);

  double get subtotal => cart.fold<double>(0, (sum, item) => sum + item.lineTotal);

  void addToCart(MenuProduct product) {
    final existingIndex = cart.indexWhere((item) => item.product.id == product.id);
    if (existingIndex >= 0) {
      cart[existingIndex].quantity += 1;
    } else {
      cart.add(CartLineItem(product: product));
    }
    notifyListeners();
  }

  void updateQuantity(String productId, int quantity) {
    final index = cart.indexWhere((item) => item.product.id == productId);
    if (index < 0) return;
    if (quantity <= 0) {
      cart.removeAt(index);
    } else {
      cart[index].quantity = quantity;
    }
    notifyListeners();
  }

  void removeFromCart(String productId) {
    cart.removeWhere((item) => item.product.id == productId);
    notifyListeners();
  }

  void clearCart() {
    cart.clear();
    notifyListeners();
  }
}

class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({super.key, required super.notifier, required super.child});

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppStateScope>();
    assert(scope != null, 'AppStateScope not found in widget tree');
    return scope!.notifier!;
  }
}
