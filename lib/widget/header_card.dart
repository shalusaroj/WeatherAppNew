import 'package:flutter/material.dart';

class HeaderCard extends StatelessWidget {
  const HeaderCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xffFFD600),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Berlin",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
          const Text("80% chance of rain"),
          const SizedBox(height: 12),

          const Text(
            "20°C",
            style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 6),
          const Text("☁ Cloudy   Today, 04 Sep"),

          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text("Hourly forecast"),
              Icon(Icons.arrow_forward)
            ],
          )
        ],
      ),
    );
  }
}
