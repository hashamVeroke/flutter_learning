import 'package:flutter/material.dart';

class HourlyForeCastItem extends StatelessWidget {
   final IconData icon;
  final String time;
  final String temperature;
  const HourlyForeCastItem({
    super.key,
    required this.time,
    required this.temperature,
     required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsetsGeometry.fromLTRB(20, 8, 20, 8),
        child: Column(
          children: [
            Text(
              time,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 5),
            Icon(icon, size: 32, color: Colors.white),
            SizedBox(height: 5),
            Text(
              temperature,
              style: const TextStyle(fontSize: 16, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
