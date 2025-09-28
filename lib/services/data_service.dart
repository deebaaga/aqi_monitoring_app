import '../models/sensor_reading.dart';

abstract class DataService {
  Stream<SensorReading> get sensorStream; // For live readings
  Stream<List<SensorReading>> get historyStream; // For past data
  void dispose(); // Close streams
}
