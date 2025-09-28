import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/mock_data_service.dart';
import '../widgets/aqi_card.dart';
import '../widgets/pollutant_card.dart';
import '../../models/sensor_reading.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final mockService = Provider.of<MockDataService>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Breathe Safe')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            // Top AQI Card
            StreamBuilder<SensorReading>(
              stream: mockService.sensorStream,
              builder: (context, snapshot) {
                if (!snapshot.hasData) return const CircularProgressIndicator();
                final reading = snapshot.data!;
                return AqiCard(reading: reading);
              },
            ),

            const SizedBox(height: 16),

            // Pollutant Cards with mini charts
            StreamBuilder<List<SensorReading>>(
              stream: mockService.historyStream,
              builder: (context, snapshot) {
                if (!snapshot.hasData) return const CircularProgressIndicator();
                final history = snapshot.data!;
                final latest = history.last;

                // Map individual histories
                final pm25History = history.map((r) => r.pm25).toList();
                final pm10History = history.map((r) => r.pm10).toList();
                final co2History = history.map((r) => r.co2).toList();
                final tempHistory = history.map((r) => r.temperature).toList();
                final humidityHistory = history.map((r) => r.humidity).toList();
                final pressureHistory = history.map((r) => r.pressure).toList();

                return SizedBox(
                  height: 180,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    children: [
                      PollutantCard(
                        name: 'PM2.5',
                        value: latest.pm25,
                        safeLimit: 60,
                        unit: 'µg/m³',
                        history: pm25History,
                      ),
                      PollutantCard(
                        name: 'PM10',
                        value: latest.pm10,
                        safeLimit: 100,
                        unit: 'µg/m³',
                        history: pm10History,
                      ),
                      PollutantCard(
                        name: 'CO₂',
                        value: latest.co2,
                        safeLimit: 1000,
                        unit: 'ppm',
                        history: co2History,
                      ),
                      PollutantCard(
                        name: 'Temperature',
                        value: latest.temperature,
                        safeLimit: 35,
                        unit: '°C',
                        history: tempHistory,
                      ),
                      PollutantCard(
                        name: 'Humidity',
                        value: latest.humidity,
                        safeLimit: 70,
                        unit: '%',
                        history: humidityHistory,
                      ),
                      PollutantCard(
                        name: 'Pressure',
                        value: latest.pressure,
                        safeLimit: 1013,
                        unit: 'hPa',
                        history: pressureHistory,
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
