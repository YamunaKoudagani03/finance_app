import 'package:flutter/material.dart';
class StatsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text("Stats"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            /// BALANCE CARD
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Text("\$13580",
                      style: TextStyle(
                          fontSize: 24, fontWeight: FontWeight.bold)),
                  Text("Available balance"),

                  SizedBox(height: 20),

                  /// SIMPLE CIRCLE (instead of chart)
                  Container(
                    height: 120,
                    width: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(width: 12, color: Colors.blue),
                    ),
                    child: Center(child: Text("June")),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            /// TRANSACTIONS LIST
            Expanded(
              child: ListView(
                children: [
                  transactionTile("Facebook", "+7000", Colors.green),
                  transactionTile("Vodafone", "-58", Colors.red),
                  transactionTile("Upwork", "+975.48", Colors.green),
                  transactionTile("Amazon", "-70", Colors.red),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget transactionTile(String title, String amount, Color color) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text(amount, style: TextStyle(color: color)),
        ],
      ),
    );
  }
}