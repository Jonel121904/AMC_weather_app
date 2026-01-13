// test/weather_model_test.dart

import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/models/weather.dart'; // Adjust the import path based on your project name

void main() {
  group('Weather.fromJson', () {
    test('should correctly parse a valid JSON response from OpenWeatherMap API', () {
      // 1. Arrange: A realistic JSON sample from OpenWeatherMap for Manila.
      const String jsonString = '''
      {
        "coord": {
          "lon": 120.9822,
          "lat": 14.6042
        },
        "weather": [
          {
            "id": 803,
            "main": "Clouds",
            "description": "broken clouds",
            "icon": "04d"
          }
        ],
        "base": "stations",
        "main": {
          "temp": 31.24,
          "feels_like": 38.24,
          "temp_min": 30.94,
          "temp_max": 31.24,
          "pressure": 1009,
          "humidity": 74
        },
        "visibility": 10000,
        "wind": {
          "speed": 3.6,
          "deg": 110
        },
        "clouds": {
          "all": 75
        },
        "dt": 1673752800,
        "sys": {
          "type": 1,
          "id": 8160,
          "country": "PH",
          "sunrise": 1673734934,
          "sunset": 1673775836
        },
        "timezone": 28800,
        "id": 1701668,
        "name": "Manila",
        "cod": 200
      }
      ''';

      final Map<String, dynamic> jsonMap = json.decode(jsonString);

      // 2. Act: Call the Weather.fromJson factory constructor.
      final Weather weather = Weather.fromJson(jsonMap);

      // 3. Assert: Verify that the created Weather object has the correct properties.
      expect(weather, isA<Weather>());
      expect(weather.cityName, 'Manila');
      expect(weather.temperature, 31.24);
      expect(weather.mainCondition, 'Clouds');
      expect(weather.humidity, 74);
      expect(weather.windSpeed, 3.6);
    });
  });
}

