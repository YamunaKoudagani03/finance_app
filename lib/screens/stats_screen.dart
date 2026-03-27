import 'package:flutter/material.dart';
import 'dart:math';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text("Stats"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                ),
              ],
            ),
            child: Row(
              children: [
                // 🔹 LEFT SIDE
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "\$13580",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text("Available balance",
                          style: TextStyle(color: Colors.grey)),

                      SizedBox(height: 10),

                      // ✅ RECEIVED BELOW BALANCE
                      Row(
                        children: [
                          Icon(Icons.arrow_downward,
                              color: Colors.green, size: 16),
                          SizedBox(width: 5),
                          Text("Received \$4074"),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 10),

                // 🔹 RIGHT SIDE
                Column(
                  children: [
                    // ✅ SPEND ABOVE CHART
                    Row(
                      children: const [
                        Icon(Icons.arrow_upward,
                            color: Colors.red, size: 16),
                        SizedBox(width: 5),
                        Text("Spend \$3123"),
                      ],
                    ),

                    const SizedBox(height: 10),

                    // 🔹 CHART
                    SizedBox(
                      height: 120,
                      width: 120,
                      child: CustomPaint(
                        painter: CircleChartPainter(),
                        child: const Center(
                          child: Text("June",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),

          const SizedBox(height: 20),

          // 🔹 HEADER
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text("Transactions",
                  style:
                      TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Text("See All", style: TextStyle(color: Colors.blue)),
            ],
          ),

          const SizedBox(height: 10),

          // 🔹 TRANSACTIONS
          const TransactionItem(
              "Facebook", "Salary", "+ \$7000", "12:45 PM", true,
              "assets/facebook.png"),
          const TransactionItem(
              "Vodafone", "Phone", "- \$58", "10:13 AM", false,
              "assets/vodafone.png"),
          const TransactionItem(
              "Upwork", "Freelance", "+ \$975.48", "7 Jun", true,
              "assets/upwork.jpg"),
          const TransactionItem(
              "Amazon", "Shopping", "- \$70", "5 Jun", false,
              "assets/amazon.jpg"),
        ],
      ),
    );
  }
}

//// 🔥 CHART (UNCHANGED)
class CircleChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    double strokeWidth = 14;
    Rect rect = Rect.fromLTWH(0, 0, size.width, size.height);

    Paint blue = Paint()
      ..color = Colors.blue
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    Paint green = Paint()
      ..color = Colors.green
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    Paint red = Paint()
      ..color = Colors.red
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    double start = -3.14 / 2;

    double blueSweep = 2 * 3.14 * 0.47;
    double greenSweep = 2 * 3.14 * 0.30;
    double redSweep = 2 * 3.14 * 0.23;

    canvas.drawArc(rect, start, blueSweep, false, blue);
    canvas.drawArc(rect, start + blueSweep, greenSweep, false, green);
    canvas.drawArc(
        rect, start + blueSweep + greenSweep, redSweep, false, red);

    drawText(canvas, size, start + blueSweep / 2, "47%");
    drawText(canvas, size, start + blueSweep + greenSweep / 2, "30%");
    drawText(
        canvas,
        size,
        start + blueSweep + greenSweep + redSweep / 2,
        "23%");
  }

  void drawText(Canvas canvas, Size size, double angle, String text) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: text,
        style: const TextStyle(
            fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black),
      ),
      textDirection: TextDirection.ltr,
    );

    textPainter.layout();

    double radius = size.width / 2;
    double x = radius + (radius - 15) * cos(angle) - textPainter.width / 2;
    double y = radius + (radius - 15) * sin(angle) - textPainter.height / 2;

    textPainter.paint(canvas, Offset(x, y));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

//// 🔹 TRANSACTION ITEM (UNCHANGED)
class TransactionItem extends StatelessWidget {
  final String title, subtitle, amount, time, logo;
  final bool isIncome;

  const TransactionItem(this.title, this.subtitle, this.amount, this.time,
      this.isIncome, this.logo,
      {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            height: 45,
            width: 45,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Image.asset(logo),
          ),
          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                Text(subtitle,
                    style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(amount,
                  style: TextStyle(
                      color: isIncome ? Colors.green : Colors.red,
                      fontWeight: FontWeight.bold)),
              Text(time, style: const TextStyle(color: Colors.grey)),
            ],
          )
        ],
      ),
    );
  }
}
