import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/cart_item.dart';
import '../../domain/entities/product.dart';

final cartProvider =
    NotifierProvider<CartNotifier, List<CartItem>>(CartNotifier.new);

class CartNotifier extends Notifier<List<CartItem>> {
  @override
  List<CartItem> build() => const [];

  void add(Product product, {int quantity = 1}) {
    final index = state.indexWhere((item) => item.product.id == product.id);
    if (index == -1) {
      state = [...state, CartItem(product: product, quantity: quantity)];
      return;
    }

    final updated = [...state];
    final current = updated[index];
    updated[index] = current.copyWith(quantity: current.quantity + quantity);
    state = updated;
  }

  void increment(String productId) {
    _updateQuantity(productId, 1);
  }

  void decrement(String productId) {
    final index = state.indexWhere((item) => item.product.id == productId);
    if (index == -1) return;

    final current = state[index];
    if (current.quantity <= 1) {
      remove(productId);
      return;
    }
    _updateQuantity(productId, -1);
  }

  void remove(String productId) {
    state = state.where((item) => item.product.id != productId).toList();
  }

  void clear() {
    state = const [];
  }

  void _updateQuantity(String productId, int delta) {
    final index = state.indexWhere((item) => item.product.id == productId);
    if (index == -1) return;
    final updated = [...state];
    final current = updated[index];
    updated[index] = current.copyWith(quantity: current.quantity + delta);
    state = updated;
  }
}

final cartItemsCountProvider = Provider<int>((ref) {
  final items = ref.watch(cartProvider);
  return items.fold<int>(0, (total, item) => total + item.quantity);
});

final cartTotalProvider = Provider<double>((ref) {
  final items = ref.watch(cartProvider);
  return items.fold<double>(0, (total, item) => total + item.subtotal);
});

final cartSubtotalProvider = Provider<double>((ref) {
  return ref.watch(cartTotalProvider);
});
