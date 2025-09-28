import 'package:flutter/material.dart';
import '../../models/sensor_reading.dart';

class AqiCard extends StatelessWidget {
  final SensorReading reading;

  const AqiCard({super.key, required this.reading});

  @override
  Widget build(BuildContext context) {
    // Wrap the int from aqiColor getter with Color()
    Color aqiColor = Color(reading.aqiColor);

    return Card(
      color: const Color.fromARGB(130, 112, 128, 174),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 6,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              'AQI: ${reading.aqi.toStringAsFixed(1)}',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: aqiColor,
              ),
            ),
            const SizedBox(height: 8),
            // Use exact getter names
            Text(
              reading.status,
              style: TextStyle(fontSize: 18, color: aqiColor),
            ),
            const SizedBox(height: 12),
            Text(
              reading.healthTip,
              style: const TextStyle(fontSize: 14, color: Colors.white70),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
