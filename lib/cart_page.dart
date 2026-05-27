import 'package:flutter/material.dart';
import 'cart_data.dart';
import 'checkout_page.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {

  int totalPrice() {

    int total = 0;

    for (var item in cartItems) {

      total = total +
          ((item['price'] as int) *
              (item['quantity'] as int));
    }

    return total;
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,

        title: const Text(
          "My Cart",

          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),

        iconTheme: const IconThemeData(
          color: Colors.black,
        ),
      ),

      body: Center(
        child: Container(
          constraints: const BoxConstraints(
            maxWidth: 430,
          ),

          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 20),

            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                const SizedBox(height: 10),

                Text(
                  "Your Cart (${cartItems.length})",

                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                Expanded(
                  child: ListView.builder(
                    itemCount: cartItems.length,

                    itemBuilder: (context, index) {

                      var item = cartItems[index];

                      return Container(
                        margin:
                            const EdgeInsets.only(bottom: 18),

                        padding:
                            const EdgeInsets.all(12),

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                              BorderRadius.circular(20),
                        ),

                        child: Row(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,

                          children: [

                            ClipRRect(
                              borderRadius:
                                  BorderRadius.circular(15),

                              child: Image.network(
                                item['image'],
                                height: 110,
                                width: 90,
                                fit: BoxFit.cover,
                              ),
                            ),

                            const SizedBox(width: 15),

                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,

                                children: [

                                  Text(
                                    item['title'],

                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 6),

                                  Text(
                                    "Size - ${item['size'] ?? "M"}",

                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey,
                                    ),
                                  ),

                                  const SizedBox(height: 15),

                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment
                                            .spaceBetween,

                                    children: [

                                      Text(
                                        "\$${item['price'] * item['quantity']}",

                                        style:
                                            const TextStyle(
                                          fontWeight:
                                              FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),

                                      Container(
                                        padding:
                                            const EdgeInsets
                                                .symmetric(
                                          horizontal: 10,
                                          vertical: 6,
                                        ),

                                        decoration:
                                            BoxDecoration(
                                          color:
                                              Colors.grey[200],

                                          borderRadius:
                                              BorderRadius
                                                  .circular(20),
                                        ),

                                        child: Row(
                                          children: [

                                            GestureDetector(
                                              onTap: () {

                                                setState(() {

                                                  if (item[
                                                          'quantity'] >
                                                      1) {

                                                    item['quantity']--;
                                                  }
                                                });
                                              },

                                              child: const Icon(
                                                Icons.remove,
                                                size: 18,
                                              ),
                                            ),

                                            const SizedBox(
                                                width: 10),

                                            Text(
                                              item['quantity']
                                                  .toString(),
                                            ),

                                            const SizedBox(
                                                width: 10),

                                            GestureDetector(
                                              onTap: () {

                                                setState(() {
                                                  item['quantity']++;
                                                });
                                              },

                                              child: const Icon(
                                                Icons.add,
                                                size: 18,
                                              ),
                                            ),

                                          ],
                                        ),
                                      ),

                                      GestureDetector(
                                        onTap: () {

                                          setState(() {
                                            cartItems.removeAt(
                                                index);
                                          });
                                        },

                                        child: const Icon(
                                          Icons.delete_outline,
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

                Container(
                  padding: const EdgeInsets.all(20),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.circular(20),
                  ),

                  child: Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,

                    children: [

                      const Text(
                        "Total",

                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        "\$${totalPrice()}",

                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                    ],
                  ),
                ),

                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: () {

                    Navigator.push(
                      context,

                      MaterialPageRoute(
                        builder: (context) =>
                            const CheckoutPage(),
                      ),
                    );
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    minimumSize:
                        const Size(double.infinity, 55),

                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(30),
                    ),
                  ),

                  child: const Text(
                    "Checkout",

                    style: TextStyle(
                      fontSize: 16,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

              ],
            ),
          ),
        ),
      ),
    );
  }
}