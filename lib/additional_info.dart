import 'package:flutter/material.dart';

class AdditionalInfo extends StatelessWidget {
  final IconData icon;
  final String addInfoWeather;
  final double addInfoValue;

  const AdditionalInfo({
    super.key,
    required this.icon,
    required this.addInfoWeather,
    required this.addInfoValue,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Column(
        children: [
          Icon(icon, size: 35),
          Text(
            addInfoWeather,
            style: const TextStyle(fontSize: 16),
          ),
          Text(
            addInfoValue % 1 == 0
                ? addInfoValue
                    .toInt()
                    .toString() // Convert whole numbers to int (removes .0)
                : addInfoValue.toString(),
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
