import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'cart_data.dart';
import 'home_page.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {

  final TextEditingController nameController =
      TextEditingController();

  final TextEditingController phoneController =
      TextEditingController();

  final TextEditingController addressController =
      TextEditingController();

  final TextEditingController cityController =
      TextEditingController();

  int totalPrice() {

    int total = 0;

    for (var item in cartItems) {

      total +=
          ((item['price'] as int) *
              (item['quantity'] as int));
    }

    return total;
  }

  Future<void> placeOrder() async {

    await FirebaseFirestore.instance
        .collection('orders')
        .add({

      'userEmail':
          FirebaseAuth.instance.currentUser?.email,

      'name': nameController.text,
      'phone': phoneController.text,
      'address': addressController.text,
      'city': cityController.text,

      'items': cartItems,

      'total': totalPrice(),

      'createdAt': Timestamp.now(),

      'status': 'Pending',
    });

    cartItems.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Order Placed Successfully"),
      ),
    );

    Navigator.pushAndRemoveUntil(
      context,

      MaterialPageRoute(
        builder: (context) => const HomePage(),
      ),

      (route) => false,
    );
  }

  Widget customField(
    TextEditingController controller,
    String hint,
  ) {

    return Padding(
      padding: const EdgeInsets.only(bottom: 15),

      child: TextField(
        controller: controller,

        decoration: InputDecoration(
          hintText: hint,

          filled: true,
          fillColor: Colors.white,

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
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
          "Checkout",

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

          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 20),

            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  const SizedBox(height: 10),

                  const Text(
                    "Delivery Details",

                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 25),

                  customField(
                    nameController,
                    "Full Name",
                  ),

                  customField(
                    phoneController,
                    "Phone Number",
                  ),

                  customField(
                    addressController,
                    "Address",
                  ),

                  customField(
                    cityController,
                    "City",
                  ),

                  const SizedBox(height: 20),

                  Container(
                    width: double.infinity,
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

                  const SizedBox(height: 25),

                  ElevatedButton(
                    onPressed: placeOrder,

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
                      "Place Order",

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
      ),
    );
  }
}