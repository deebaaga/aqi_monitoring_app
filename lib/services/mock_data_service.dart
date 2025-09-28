import 'dart:async';
import 'dart:math';
import '../models/sensor_reading.dart';

class MockDataService {
  final Random _rand = Random();

  final StreamController<SensorReading> _sensorController =
      StreamController<SensorReading>.broadcast();
  final StreamController<List<SensorReading>> _historyController =
      StreamController<List<SensorReading>>.broadcast();

  final List<SensorReading> _history = [];

  MockDataService() {
    Timer.periodic(const Duration(seconds: 3), (_) => _addRandomData());
  }

  Stream<SensorReading> get sensorStream => _sensorController.stream;
  Stream<List<SensorReading>> get historyStream => _historyController.stream;

  void _addRandomData() {
    final pm25 = 20 + _rand.nextDouble() * 100;
    final pm10 = 40 + _rand.nextDouble() * 120;
    final co2 = 300 + _rand.nextDouble() * 1000;
    final temperature = 20 + _rand.nextDouble() * 15;
    final humidity = 40 + _rand.nextDouble() * 40;
    final pressure = 990 + _rand.nextDouble() * 40;
    final aqi = (pm25 + pm10) / 2;

    final reading = SensorReading(
      timestamp: DateTime.now(),
      pm25: pm25,
      pm10: pm10,
      co2: co2,
      temperature: temperature,
      humidity: humidity,
      pressure: pressure,
      aqi: aqi,
    );

    _sensorController.add(reading);

    _history.add(reading);
    if (_history.length > 20) _history.removeAt(0);
    _historyController.add(_history);
  }

  void dispose() {
    _sensorController.close();
    _historyController.close();
  }
}
