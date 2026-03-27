
import 'package:flutter/material.dart';

class TransactionsScreen extends StatelessWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text("Transactions"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          // 🔹 Filters
          FilterRow(),
          SizedBox(height: 20),

          // 🔹 Today Section
          SectionTitle("Today"),
          SizedBox(height: 10),

          TransactionCard(
            "Foodpanda",
            "Meal",
            "- \$15.85",
            "10:00 PM",
            "assets/foodpanda.png",
            false,
          ),
          TransactionCard(
            "Vodafone",
            "Phone",
            "- \$58",
            "04:13 PM",
            "assets/vodafone.png",
            false,
          ),
          TransactionCard(
            "Facebook",
            "Salary",
            "+ \$7000",
            "11:45 AM",
            "assets/facebook.png",
            true,
          ),
          TransactionCard(
            "Uber",
            "Transport",
            "- \$8.75",
            "08:30 AM",
            "assets/uber.png",
            false,
          ),

          SizedBox(height: 20),

          // 🔹 Yesterday Section
          SectionTitle("Yesterday"),
          SizedBox(height: 10),

          TransactionCard(
            "Uber Eats",
            "Meal",
            "- \$25",
            "01:30 PM",
            "assets/ubereats.jpg",
            false,
          ),
          TransactionCard(
            "Citibank",
            "Transfer",
            "+ \$975.48",
            "09:39 AM",
            "assets/citibank.png",
            true,
          ),
        ],
      ),
    );
  }
}

//// 🔹 FILTER ROW
class FilterRow extends StatelessWidget {
  const FilterRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children:[
        FilterChipWidget("All", true),
        SizedBox(width: 8),
        FilterChipWidget("Received", false),
        SizedBox(width: 8),
        FilterChipWidget("Spend", false),
      ],
    );
  }
}

//// 🔹 FILTER CHIP
class FilterChipWidget extends StatelessWidget {
  final String label;
  final bool isSelected;

  const FilterChipWidget(this.label, this.isSelected, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? Colors.blue : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.black,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

//// 🔹 SECTION TITLE
class SectionTitle extends StatelessWidget {
  final String title;

  const SectionTitle(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

//// 🔹 TRANSACTION CARD
class TransactionCard extends StatelessWidget {
  final String title, subtitle, amount, time, logo;
  final bool isIncome;

  const TransactionCard(
    this.title,
    this.subtitle,
    this.amount,
    this.time,
    this.logo,
    this.isIncome,
    {super.key}
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          // 🔹 Logo
          Container(
            height: 45,
            width: 45,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Image.asset(logo),
          ),

          const SizedBox(width: 12),

          // 🔹 Title + Subtitle
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                    fontWeight: FontWeight.w600, fontSize: 16),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(color: Colors.grey, fontSize: 13),
              ),
            ],
          ),

          const Spacer(),

          // 🔹 Amount + Time
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: TextStyle(
                  color: isIncome ? Colors.green : Colors.red,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                time,
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}