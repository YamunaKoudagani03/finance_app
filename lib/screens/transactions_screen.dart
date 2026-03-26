import 'package:flutter/material.dart';
class TransactionScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text("Transactions"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          transactionItem("Foodpanda", "-15.85"),
          transactionItem("Vodafone", "-58"),
          transactionItem("Facebook", "+7000"),
          transactionItem("Uber", "-8.75"),
        ],
      ),
    );
  }

  Widget transactionItem(String name, String amount) {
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
          Text(name),
          Text(amount),
        ],
      ),
    );
  }
}