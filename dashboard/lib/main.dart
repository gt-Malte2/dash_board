import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: Scaffold(body: RingChartCard())));
}

class RingChartCard extends StatefulWidget {
  const RingChartCard({super.key});

  @override
  State<RingChartCard> createState() => _RingChartCardState();
}

class _RingChartCardState extends State<RingChartCard> {
  bool isPressed = false;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 350,
        height: 350,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: GestureDetector(
            onTapDown: (_) {
              setState(() {
                isPressed = true;
              });
            },
            onTapUp: (_) {
              setState(() {
                isPressed = false;
              });
            },
            onTapCancel: () {
              setState(() {
                isPressed = false;
              });
            },
            child: AnimatedScale(
              scale: isPressed ? 1.5 : 1.0,
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              child: Icon(
                Icons.donut_large_sharp,
                size: 350,
                color: Colors.blueAccent,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
