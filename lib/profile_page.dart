import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'login_page.dart';
import 'orders_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Widget profileItem(
    BuildContext context,
    IconData icon,
    String title,
  ) {

    return Container(
      width: double.infinity,

      padding: const EdgeInsets.symmetric(
        vertical: 18,
        horizontal: 20,
      ),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),

      child: Row(
        children: [

          Icon(icon),

          const SizedBox(width: 15),

          Text(
            title,

            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),

          const Spacer(),

          const Icon(
            Icons.arrow_forward_ios,
            size: 16,
            color: Colors.grey,
          ),

        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        centerTitle: true,

        title: const Text(
          "Profile",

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

            child: Column(
              children: [

                const SizedBox(height: 10),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(25),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.circular(25),
                  ),

                  child: Column(
                    children: [

                      Container(
                        height: 90,
                        width: 90,

                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.grey[300],
                        ),

                        child: const Icon(
                          Icons.person,
                          size: 50,
                          color: Colors.black54,
                        ),
                      ),

                      const SizedBox(height: 15),

                      const Text(
                        "LUVA User",

                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        user?.email ?? "No Email",

                        style: const TextStyle(
                          color: Colors.grey,
                        ),
                      ),

                    ],
                  ),
                ),

                const SizedBox(height: 25),

                GestureDetector(
                  onTap: () {

                    Navigator.push(
                      context,

                      MaterialPageRoute(
                        builder: (context) =>
                            const OrdersPage(),
                      ),
                    );
                  },

                  child: profileItem(
                    context,
                    Icons.receipt_long,
                    "My Orders",
                  ),
                ),

                const SizedBox(height: 10),

                profileItem(
                  context,
                  Icons.favorite_border,
                  "Wishlist",
                ),

                const SizedBox(height: 10),

                profileItem(
                  context,
                  Icons.location_on_outlined,
                  "Address",
                ),

                const SizedBox(height: 10),

                profileItem(
                  context,
                  Icons.credit_card,
                  "Payment Methods",
                ),

                const SizedBox(height: 10),

                profileItem(
                  context,
                  Icons.settings,
                  "Settings",
                ),

                const Spacer(),

                ElevatedButton(
                  onPressed: () async {

                    await FirebaseAuth.instance
                        .signOut();

                    Navigator.pushAndRemoveUntil(
                      context,

                      MaterialPageRoute(
                        builder: (context) =>
                            const LoginPage(),
                      ),

                      (route) => false,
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
                    "Logout",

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