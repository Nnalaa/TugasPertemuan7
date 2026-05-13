import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'cart_provider.dart';
import 'checkout_page.dart';

void main() {
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CartPage(),
    );
  }
}

class AppColors {
  static const background = Color(0xff0F172A);
  static const card = Color(0xff1E293B);
  static const primary = Color(0xff06B6D4);
}

class CartPage extends ConsumerWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final cartItems = ref.watch(cartProvider);

    int total = 0;

    for (var item in cartItems) {
      total += item.price * item.quantity;
    }

    final totalCart = cartItems
        .where((item) => item.quantity > 0)
        .length;

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,

        title: const Text(
          'breewcoffee',

          style: TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [

          Stack(
            children: [

              const Padding(
                padding: EdgeInsets.only(
                  right: 20,
                  top: 10,
                ),

                child: Icon(
                  Icons.shopping_cart,
                  color: Colors.white,
                  size: 30,
                ),
              ),

              if (totalCart > 0)

                Positioned(
                  right: 12,
                  top: 5,

                  child: Container(
                    padding: const EdgeInsets.all(6),

                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),

                    child: Text(
                      totalCart.toString(),

                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {

          // TABLET MODE

          if (constraints.maxWidth > 600) {

            return Padding(
              padding: const EdgeInsets.all(30),

              child: Row(
                children: [

                  Expanded(
                    flex: 3,

                    child: _productList(
                      ref,
                      cartItems,
                    ),
                  ),

                  const SizedBox(width: 20),

                  Expanded(
                    child: _checkoutSection(
                      context,
                      total,
                      cartItems,
                    ),
                  ),
                ],
              ),
            );
          }

          // MOBILE MODE

          return Column(
            children: [

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(18),

                  child: _productList(
                    ref,
                    cartItems,
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(18),

                child: _checkoutSection(
                  context,
                  total,
                  cartItems,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _productList(
      WidgetRef ref,
      List cartItems,
      ) {

    return ListView.builder(
      itemCount: cartItems.length,

      itemBuilder: (context, index) {

        final item = cartItems[index];

        return Container(
          margin: const EdgeInsets.only(bottom: 18),
          padding: const EdgeInsets.all(14),

          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(24),
          ),

          child: Row(
            children: [

              ClipRRect(
                borderRadius: BorderRadius.circular(18),

                child: Image.asset(
                  item.image,
                  width: 90,
                  height: 90,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [

                    Text(
                      item.name,

                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    const Text(
                      'Fresh Drink',

                      style: TextStyle(
                        color: Colors.white70,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      'Rp ${item.price}',

                      style: const TextStyle(
                        color: AppColors.primary,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              Column(
                children: [

                  GestureDetector(
                    onTap: () {

                      ref
                          .read(cartProvider.notifier)
                          .increaseQty(index);
                    },

                    child: Container(
                      padding: const EdgeInsets.all(8),

                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius:
                        BorderRadius.circular(12),
                      ),

                      child: const Icon(
                        Icons.add,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  Padding(
                    padding:
                    const EdgeInsets.symmetric(
                      vertical: 10,
                    ),

                    child: Text(
                      item.quantity.toString(),

                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  GestureDetector(
                    onTap: () {

                      ref
                          .read(cartProvider.notifier)
                          .decreaseQty(index);
                    },

                    child: Container(
                      padding: const EdgeInsets.all(8),

                      decoration: BoxDecoration(
                        color: Colors.white10,
                        borderRadius:
                        BorderRadius.circular(12),
                      ),

                      child: const Icon(
                        Icons.remove,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _checkoutSection(
      BuildContext context,
      int total,
      List cartItems,
      ) {

    return Container(
      padding: const EdgeInsets.all(24),

      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(30),
      ),

      child: Column(
        mainAxisSize: MainAxisSize.min,

        children: [

          Row(
            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,

            children: [

              const Text(
                'Total',

                style: TextStyle(
                  color: Colors.white70,
                ),
              ),

              Text(
                'Rp $total',

                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,

            child: ElevatedButton(
              onPressed: () {

                Navigator.push(
                  context,

                  MaterialPageRoute(
                    builder: (_) => CheckoutPage(
                      total: total,
                      items: cartItems,
                    ),
                  ),
                );
              },

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor:
                AppColors.primary,

                padding:
                const EdgeInsets.symmetric(
                  vertical: 16,
                ),
              ),

              child: const Text('Checkout'),
            ),
          ),
        ],
      ),
    );
  }
}