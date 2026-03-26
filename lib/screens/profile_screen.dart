import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key}); // ✅ added constructor (important)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100, // ✅ fixed
      appBar: AppBar(
        title: const Text("My Profile"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            /// PROFILE CARD
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.2), // ✅ FIX
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  )
                ],
              ),
              child: Column(
                children: const [
                  CircleAvatar(
                    radius: 40,
                    backgroundImage:
                        NetworkImage("https://i.pravatar.cc/150?img=3"),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "James Dennis",
                    style: TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text("UI/UX Designer"),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// CARD DESIGN
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.blue, Colors.purple],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text("Shopping card",
                      style: TextStyle(color: Colors.white)),
                  SizedBox(height: 20),
                  Text(
                    "**** **** **** 3960",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      letterSpacing: 2,
                    ),
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("JAMES DENNIS",
                          style: TextStyle(color: Colors.white)),
                      Text("10/22",
                          style: TextStyle(color: Colors.white)),
                    ],
                  )
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// BANK ACCOUNTS
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.2), // ✅ FIX
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [

                  Text(
                    "Bank Accounts",
                    style: TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16),
                  ),

                  SizedBox(height: 15),

                  /// BANK NAME
                  Row(
                    children: [
                      Icon(Icons.account_balance,
                          color: Colors.blue, size: 22),
                      SizedBox(width: 12),
                      Text("Citibank",
                          style: TextStyle(fontSize: 14)),
                    ],
                  ),

                  SizedBox(height: 12),

                  /// ACCOUNT NAME
                  Row(
                    children: [
                      Icon(Icons.person_outline,
                          color: Colors.orange, size: 22),
                      SizedBox(width: 12),
                      Text("James Dennis",
                          style: TextStyle(fontSize: 14)),
                    ],
                  ),

                  SizedBox(height: 12),

                  /// ACCOUNT NUMBER
                  Row(
                    children: [
                      Icon(Icons.credit_card_outlined,
                          color: Colors.green, size: 22),
                      SizedBox(width: 12),
                      Text("4582 5695 85",
                          style: TextStyle(fontSize: 14)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}