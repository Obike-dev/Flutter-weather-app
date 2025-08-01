import 'package:flutter/material.dart';

class RowCard extends StatelessWidget {
  final String forecastTime;
  final IconData forecastIcon;
  final double forecastNumber;

  const RowCard({
    super.key,
    required this.forecastTime,
    required this.forecastIcon,
    required this.forecastNumber,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 15, bottom: 15),
        child: SizedBox(
          width: 120,
          child: Column(
            children: [
              Text(
                forecastTime,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 7, bottom: 7),
                child: Icon(
                  forecastIcon,
                  size: 35,
                ),
              ),
              Text(
                forecastNumber.toString(),
                style: const TextStyle(fontSize: 15),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
