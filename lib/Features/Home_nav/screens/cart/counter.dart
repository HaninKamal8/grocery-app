import 'package:flutter/material.dart';

class Counter extends StatefulWidget {
  const Counter({super.key});

  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 30,
      width: 90,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                if (counter == 0) {
                  return;
                }
                counter--;
              });
            },
            child: const IconForCounter(
              icon: Icons.remove,
            ),
          ),

          Text(
            "$counter",
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xff7F4E1D),
            ),
          ),

          GestureDetector(
            onTap: () {
              setState(() {
                counter++;
              });
            },
            child: const IconForCounter(
              icon: Icons.add,
            ),
          ),
        ],
      ),
    );
  }
}

class IconForCounter extends StatelessWidget {
  const IconForCounter({
    super.key,
    required this.icon,
  });

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 11,
      backgroundColor: Colors.white,
      child: Icon(
        icon,
        size: 16,
        color: const Color(0xff7F4E1D),
      ),
    );
  }
}