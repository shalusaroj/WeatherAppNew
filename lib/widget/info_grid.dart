import 'package:flutter/material.dart';

class InfoGrid extends StatelessWidget {
  const InfoGrid({super.key});

  Widget _item(String title, String value) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xffFFD600),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 12)),
          const SizedBox(height: 6),
          Text(value,
              style:
              const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        _item("Sunrise", "6:15"),
        _item("Sunset", "6:15"),
        _item("Humidity", "44%"),
        _item("Wind", "5 m/s"),
        _item("Pressure", "767 mmHg"),
        _item("UV index", "3"),
      ],
    );
  }
}
