import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'collection_page.dart';
import 'product_detail_page.dart';

class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});

  Widget categoryItem(
    BuildContext context,
    String title,
    String image,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CollectionPage(title: title),
          ),
        );
      },

      child: Column(
        children: [

          ClipRRect(
            borderRadius: BorderRadius.circular(50),

            child: Image.network(
              image,
              height: 85,
              width: 85,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            title,

            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 15,
            ),
          ),

        ],
      ),
    );
  }

  Widget productCard(
    BuildContext context,
    String title,
    String image,
    int price,
  ) {

    return Container(
      padding: const EdgeInsets.all(10),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: Colors.white,
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18),

              child: Image.network(
                image,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(height: 10),

          Text(
            title,

            maxLines: 2,
            overflow: TextOverflow.ellipsis,

            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            "\$$price",

            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),

        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    double width = MediaQuery.of(context).size.width;

    bool isDesktop = width > 700;

    return SafeArea(
      child: SingleChildScrollView(

        child: Center(
          child: Container(
            constraints: BoxConstraints(
              maxWidth: isDesktop ? 1200 : 430,
            ),

            child: Column(
              children: [

                const SizedBox(height: 15),

                const Text(
                  "LUVA",

                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),

                const SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),

                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Search products",

                      prefixIcon: const Icon(Icons.search),

                      filled: true,
                      fillColor: Colors.white,

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),

                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 18,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,

                    children: [

                      categoryItem(
                        context,
                        "Men",
                        "https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg",
                      ),

                      categoryItem(
                        context,
                        "Women",
                        "https://images.pexels.com/photos/415829/pexels-photo-415829.jpeg",
                      ),

                      categoryItem(
                        context,
                        "Kids",
                        "https://images.pexels.com/photos/1620760/pexels-photo-1620760.jpeg",
                      ),

                    ],
                  ),
                ),

                const SizedBox(height: 35),

                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.all(24),

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28),

                    gradient: const LinearGradient(
                      colors: [
                        Color(0xfff8f1e7),
                        Color(0xffefe2cf),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,

                          children: [

                            const Text(
                              "NEW\nCOLLECTION",

                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                height: 1,
                                color: Colors.black,
                              ),
                            ),

                            const SizedBox(height: 20),

                            SizedBox(
                              height: 45,

                              child: ElevatedButton(
                                onPressed: () {},

                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.black,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                ),

                                child: const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 10),

                                  child: Text(
                                    "Shop Now",

                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),

                          ],
                        ),
                      ),

                      const SizedBox(width: 20),

                      ClipRRect(
                        borderRadius: BorderRadius.circular(20),

                        child: Image.network(
                          "https://images.pexels.com/photos/994523/pexels-photo-994523.jpeg",
                          height: 190,
                          width: 120,
                          fit: BoxFit.cover,
                        ),
                      ),

                    ],
                  ),
                ),

                const SizedBox(height: 30),

                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [

                      Text(
                        "Best Sellers",

                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),

                      Text(
                        "See All",

                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                    ],
                  ),
                ),

                const SizedBox(height: 18),

                StreamBuilder(
                  stream: FirebaseFirestore.instance
                      .collection('products')
                      .snapshots(),

                  builder: (context, snapshot) {

                    if (!snapshot.hasData) {

                      return const Padding(
                        padding: EdgeInsets.all(20),
                        child: CircularProgressIndicator(),
                      );
                    }

                    var products = snapshot.data!.docs;

                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),

                      child: GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),

                        itemCount: products.length,

                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: isDesktop ? 4 : 3,
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 15,
                          childAspectRatio: 0.58,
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

                            child: productCard(
                              context,
                              product['name'],
                              product['image'],
                              product['price'],
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),

                const SizedBox(height: 30),

              ],
            ),
          ),
        ),
      ),
    );
  }
}