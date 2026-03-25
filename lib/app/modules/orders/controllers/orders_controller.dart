import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:test_ietech/app/utill/app_logger.dart';

import '../models/catalog_models.dart';

class OrdersController extends GetxController {
  static const _storageKey = 'orders_cart_v1';

  final _storage = GetStorage();

  final searchQuery = ''.obs;
  final selectedCategory = 'All'.obs;

  final List<Product> products = [
    const Product(
      id: 'p1',
      name: 'Silk Press Shampoo',
      category: 'Hair',
      price: 4500,
      swatch: 0xFFE8B4B8,
    ),
    const Product(
      id: 'p2',
      name: 'Keratin Treatment Kit',
      category: 'Hair',
      price: 18500,
      swatch: 0xFFC4A484,
    ),
    const Product(
      id: 'p3',
      name: 'Gel Polish Set',
      category: 'Nails',
      price: 9200,
      swatch: 0xFFFF9ECD,
    ),
    const Product(
      id: 'p4',
      name: 'Cuticle Oil Duo',
      category: 'Nails',
      price: 3500,
      swatch: 0xFFFFD6E8,
    ),
    const Product(
      id: 'p5',
      name: 'HD Foundation',
      category: 'Makeup',
      price: 12000,
      swatch: 0xFFD7A88C,
    ),
    const Product(
      id: 'p6',
      name: 'Setting Spray',
      category: 'Makeup',
      price: 6800,
      swatch: 0xFFB8C5D6,
    ),
    const Product(
      id: 'p7',
      name: 'Vitamin C Serum',
      category: 'Skincare',
      price: 15500,
      swatch: 0xFFFFC966,
    ),
    const Product(
      id: 'p8',
      name: 'SPF 50 Moisturizer',
      category: 'Skincare',
      price: 8900,
      swatch: 0xFF9FD4C4,
    ),
    const Product(
      id: 'p9',
      name: 'Brow Pomade',
      category: 'Makeup',
      price: 5200,
      swatch: 0xFF8B7355,
    ),
    const Product(
      id: 'p10',
      name: 'Hair Growth Oil',
      category: 'Hair',
      price: 7200,
      swatch: 0xFF6B4E3D,
    ),
  ];

  final cartLines = <CartLine>[].obs;

  List<String> get categoryFilters {
    final set = products.map((p) => p.category).toSet().toList()..sort();
    return ['All', ...set];
  }

  List<Product> get visibleProducts {
    final q = searchQuery.value.trim().toLowerCase();
    final cat = selectedCategory.value;
    return products.where((p) {
      final matchSearch = q.isEmpty ||
          p.name.toLowerCase().contains(q) ||
          p.category.toLowerCase().contains(q);
      final matchCat = cat == 'All' || p.category == cat;
      return matchSearch && matchCat;
    }).toList();
  }

  int get cartTotalQuantity =>
      cartLines.fold<int>(0, (sum, line) => sum + line.quantity);

  double get cartSubtotal {
    double total = 0;
    for (final line in cartLines) {
      final p = productById(line.productId);
      if (p != null) total += p.price * line.quantity;
    }
    return total;
  }

  Product? productById(String id) {
    try {
      return products.firstWhere((p) => p.id == id);
    } catch (e) {
       appLog(e);
      return null;
    }
  }

  @override
  void onInit() {
    super.onInit();
    _loadCart();
  }

  void _loadCart() {
    final raw = _storage.read(_storageKey);
    if (raw is! List) {
      cartLines.clear();
      return;
    }
    final next = <CartLine>[];
    for (final item in raw) {
      if (item is Map) {
        next.add(CartLine.fromJson(Map<String, dynamic>.from(item)));
      }
    }
    cartLines.assignAll(next);
  }

  void _persistCart() {
    _storage.write(_storageKey, cartLines.map((e) => e.toJson()).toList());
  }

  void setSearch(String value) => searchQuery.value = value;

  void setCategory(String value) => selectedCategory.value = value;

  void addProduct(Product product) {
    final i = cartLines.indexWhere((l) => l.productId == product.id);
    if (i >= 0) {
      cartLines[i] = cartLines[i].copyWith(quantity: cartLines[i].quantity + 1);
    } else {
      cartLines.add(CartLine(productId: product.id, quantity: 1));
    }
    cartLines.refresh();
    _persistCart();
  }

  void incrementLine(String productId) {
    final i = cartLines.indexWhere((l) => l.productId == productId);
    if (i < 0) return;
    cartLines[i] = cartLines[i].copyWith(quantity: cartLines[i].quantity + 1);
    cartLines.refresh();
    _persistCart();
  }

  void decrementLine(String productId) {
    final i = cartLines.indexWhere((l) => l.productId == productId);
    if (i < 0) return;
    final next = cartLines[i].quantity - 1;
    if (next <= 0) {
      cartLines.removeAt(i);
    } else {
      cartLines[i] = cartLines[i].copyWith(quantity: next);
    }
    cartLines.refresh();
    _persistCart();
  }

  void removeLine(String productId) {
    cartLines.removeWhere((l) => l.productId == productId);
    cartLines.refresh();
    _persistCart();
  }

  void clearCart() {
    cartLines.clear();
    _persistCart();
  }

  int quantityInCart(String productId) {
    for (final line in cartLines) {
      if (line.productId == productId) return line.quantity;
    }
    return 0;
  }
}
