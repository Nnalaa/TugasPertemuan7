import 'package:flutter/material.dart';

class CheckoutPage extends StatefulWidget {

  final int total;
  final List items;

  const CheckoutPage({
    super.key,
    required this.total,
    required this.items,
  });

  @override
  State<CheckoutPage> createState() =>
      _CheckoutPageState();
}

class _CheckoutPageState
    extends State<CheckoutPage> {

  String payment = 'DANA';

  @override
  Widget build(BuildContext context) {

    final filteredItems = widget.items
        .where((item) => item.quantity > 0)
        .toList();

    return Scaffold(
      backgroundColor:
      const Color(0xff0F172A),

      appBar: AppBar(
        backgroundColor:
        const Color(0xff0F172A),

        elevation: 0,

        title: const Text(
          'Checkout',

          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            const Text(
              'Order Detail',

              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: filteredItems.length,

                itemBuilder: (context, index) {

                  final item =
                  filteredItems[index];

                  return Container(
                    margin:
                    const EdgeInsets.only(
                      bottom: 14,
                    ),

                    padding:
                    const EdgeInsets.all(18),

                    decoration: BoxDecoration(
                      color:
                      const Color(0xff1E293B),

                      borderRadius:
                      BorderRadius.circular(20),
                    ),

                    child: Row(
                      mainAxisAlignment:
                      MainAxisAlignment
                          .spaceBetween,

                      children: [

                        Column(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,

                          children: [

                            Text(
                              item.name,

                              style:
                              const TextStyle(
                                color:
                                Colors.white,

                                fontWeight:
                                FontWeight.bold,

                                fontSize: 18,
                              ),
                            ),

                            const SizedBox(
                              height: 6,
                            ),

                            Text(
                              '${item.quantity} x Rp ${item.price}',

                              style:
                              const TextStyle(
                                color:
                                Colors.white70,
                              ),
                            ),
                          ],
                        ),

                        Text(
                          'Rp ${item.price * item.quantity}',

                          style:
                          const TextStyle(
                            color:
                            Color(0xff06B6D4),

                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Payment Method',

              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            _paymentItem('DANA'),
            _paymentItem('QRIS'),
            _paymentItem('ShopeePay'),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(22),

              decoration: BoxDecoration(
                color: const Color(0xff1E293B),

                borderRadius:
                BorderRadius.circular(24),
              ),

              child: Row(
                mainAxisAlignment:
                MainAxisAlignment
                    .spaceBetween,

                children: [

                  const Text(
                    'Total Payment',

                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),

                  Text(
                    'Rp ${widget.total}',

                    style: const TextStyle(
                      color: Color(0xff06B6D4),
                      fontSize: 28,
                      fontWeight:
                      FontWeight.bold,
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

  Widget _paymentItem(String title) {

    return Card(
      color: const Color(0xff1E293B),

      child: RadioListTile(
        activeColor:
        const Color(0xff06B6D4),

        value: title,
        groupValue: payment,

        onChanged: (value) {

          setState(() {
            payment = value!;
          });
        },

        title: Text(
          title,

          style: const TextStyle(
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}