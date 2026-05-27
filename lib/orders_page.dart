import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,

        title: const Text(
          "My Orders",

          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),

        iconTheme:
            const IconThemeData(color: Colors.black),
      ),

      body: Center(
        child: Container(
          constraints:
              const BoxConstraints(maxWidth: 430),

          child: StreamBuilder(
            stream: FirebaseFirestore.instance
                .collection('orders')
                .where(
                  'userEmail',
                  isEqualTo:
                      FirebaseAuth.instance.currentUser?.email,
                )
                .snapshots(),

            builder: (context, snapshot) {

              if (!snapshot.hasData) {

                return const Center(
                  child: CircularProgressIndicator(),
                );
              }

              var orders = snapshot.data!.docs;

              if (orders.isEmpty) {

                return const Center(
                  child: Text(
                    "No Orders Yet",
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.all(20),

                itemCount: orders.length,

                itemBuilder: (context, index) {

                  var order = orders[index];

                  List items = order['items'];

                  return Container(
                    margin:
                        const EdgeInsets.only(bottom: 18),

                    padding: const EdgeInsets.all(18),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                          BorderRadius.circular(20),
                    ),

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceBetween,

                          children: [

                            Text(
                              "Order #${index + 1}",

                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),

                            Container(
                              padding:
                                  const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),

                              decoration: BoxDecoration(
                                color: Colors.orange
                                    .withOpacity(0.15),

                                borderRadius:
                                    BorderRadius.circular(
                                        20),
                              ),

                              child: Text(
                                order['status'],

                                style: const TextStyle(
                                  color: Colors.orange,
                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),
                            ),

                          ],
                        ),

                        const SizedBox(height: 15),

                        ...items.map((item) {

                          return Padding(
                            padding:
                                const EdgeInsets.only(
                                    bottom: 10),

                            child: Row(
                              children: [

                                ClipRRect(
                                  borderRadius:
                                      BorderRadius
                                          .circular(10),

                                  child: Image.network(
                                    item['image'],
                                    height: 55,
                                    width: 45,
                                    fit: BoxFit.cover,
                                  ),
                                ),

                                const SizedBox(width: 12),

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment
                                            .start,

                                    children: [

                                      Text(
                                        item['title'],

                                        style:
                                            const TextStyle(
                                          fontWeight:
                                              FontWeight
                                                  .bold,
                                        ),
                                      ),

                                      const SizedBox(
                                          height: 4),

                                      Text(
                                        "Qty: ${item['quantity']}  |  Size: ${item['size'] ?? "M"}",

                                        style:
                                            const TextStyle(
                                          color:
                                              Colors.grey,
                                          fontSize: 12,
                                        ),
                                      ),

                                    ],
                                  ),
                                ),

                                Text(
                                  "\$${item['price'] * item['quantity']}",

                                  style: const TextStyle(
                                    fontWeight:
                                        FontWeight.bold,
                                  ),
                                ),

                              ],
                            ),
                          );
                        }).toList(),

                        const Divider(height: 25),

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceBetween,

                          children: [

                            const Text(
                              "Total",

                              style: TextStyle(
                                fontWeight:
                                    FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),

                            Text(
                              "\$${order['total']}",

                              style: const TextStyle(
                                fontWeight:
                                    FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),

                          ],
                        ),

                      ],
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}