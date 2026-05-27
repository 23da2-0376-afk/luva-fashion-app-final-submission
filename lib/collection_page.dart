import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'product_detail_page.dart';
import 'cart_page.dart';

class CollectionPage extends StatelessWidget {
  final String title;

  const CollectionPage({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {

    double width = MediaQuery.of(context).size.width;

    int crossAxisCount = 2;

    if (width > 900) {
      crossAxisCount = 5;
    }

    else if (width > 700) {
      crossAxisCount = 4;
    }

    else if (width > 500) {
      crossAxisCount = 3;
    }

    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,

        iconTheme: const IconThemeData(
          color: Colors.black,
        ),

        title: Text(
          title,

          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [

          IconButton(
            onPressed: () {

              Navigator.push(
                context,

                MaterialPageRoute(
                  builder: (context) => const CartPage(),
                ),
              );
            },

            icon: const Icon(Icons.shopping_cart),
          ),

        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 12,
              ),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
              ),

              child: Row(
                mainAxisSize: MainAxisSize.min,

                children: [

                  Container(
                    height: 45,
                    width: 45,

                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(width: 10),

                  Text(
                    "$title Collection",

                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                ],
              ),
            ),

            const SizedBox(height: 25),

            Expanded(
              child: StreamBuilder(
                stream: FirebaseFirestore.instance
                    .collection('products')
                    .where('category', isEqualTo: title)
                    .snapshots(),

                builder: (context, snapshot) {

                  if (!snapshot.hasData) {

                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  var products = snapshot.data!.docs;

                  if (products.isEmpty) {

                    return const Center(
                      child: Text(
                        "No Products Found",
                      ),
                    );
                  }

                  return GridView.builder(

                    itemCount: products.length,

                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      childAspectRatio: 0.67,
                      crossAxisSpacing: 15,
                      mainAxisSpacing: 15,
                    ),

                    itemBuilder: (context, index) {

                      var product = products[index];

                      return GestureDetector(
                        onTap: () {

                          Navigator.push(
                            context,

                            MaterialPageRoute(
                              builder: (context) => ProductDetailPage(
                                title: product['name'],
                                image: product['image'],
                                price: product['price'],
                              ),
                            ),
                          );
                        },

                        child: Container(
                          padding: const EdgeInsets.all(10),

                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),

                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [

                              Expanded(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(15),

                                  child: Image.network(
                                    product['image'],
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),

                              const SizedBox(height: 12),

                              Text(
                                product['name'],

                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,

                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),

                              const SizedBox(height: 5),

                              Text(
                                "\$${product['price']}",

                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),

          ],
        ),
      ),
    );
  }
}