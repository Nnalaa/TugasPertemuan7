import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'dummy_data.dart';
import 'cart_item_model.dart';

class CartNotifier
    extends StateNotifier<List<CartItemModel>> {

  CartNotifier()
      : super(dummyCartItems);

  void increaseQty(int index) {

    final item = state[index];

    state[index] = item.copyWith(
      quantity: item.quantity + 1,
    );

    state = [...state];
  }

  void decreaseQty(int index) {

    final item = state[index];

    if (item.quantity > 0) {

      state[index] = item.copyWith(
        quantity: item.quantity - 1,
      );

      state = [...state];
    }
  }
}

final cartProvider =
StateNotifierProvider<
    CartNotifier,
    List<CartItemModel>>(
      (ref) => CartNotifier(),
);