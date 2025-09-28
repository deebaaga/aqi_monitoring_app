class SensorReading {
  final DateTime timestamp;
  final double pm25;
  final double pm10;
  final double co2;
  final double temperature;
  final double humidity;
  final double pressure;
  final double aqi;

  SensorReading({
    required this.timestamp,
    required this.pm25,
    required this.pm10,
    required this.co2,
    required this.temperature,
    required this.humidity,
    required this.pressure,
    required this.aqi,
  });

  // AQI category
  String get status {
    if (aqi <= 50) return 'Good';
    if (aqi <= 100) return 'Moderate';
    if (aqi <= 150) return 'Unhealthy for Sensitive Groups';
    if (aqi <= 200) return 'Unhealthy';
    if (aqi <= 300) return 'Very Unhealthy';
    return 'Hazardous';
  }

  // AQI color
  int get aqiColor {
    if (aqi <= 50) return 0xFF8BB174; // neon green
    if (aqi <= 100) return 0xFFFFFF00;
    if (aqi <= 150) return 0xFFFF7E00;
    if (aqi <= 200) return 0xFFFF0000;
    if (aqi <= 300) return 0xFF8F3F97;
    return 0xFF7E0023;
  }

  // Health tip
  String get healthTip {
    if (aqi <= 50) return 'Air quality is good. Enjoy outdoor activities!';
    if (aqi <= 100) {
      return 'Moderate air quality. Sensitive people should take precautions.';
    }
    if (aqi <= 150) {
      return 'Unhealthy for sensitive groups. Limit outdoor exertion.';
    }
    if (aqi <= 200) {
      return 'Unhealthy! Everyone should reduce outdoor activities.';
    }
    if (aqi <= 300) return 'Very Unhealthy! Avoid outdoor activities.';
    return 'Hazardous! Stay indoors and keep windows closed.';
  }
}
