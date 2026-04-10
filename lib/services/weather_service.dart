import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_riverpod/flutter_riverpod.dart';

class WeatherService {
  static const String _apiKey = 'your_openweather_api_key'; // Replace with actual API key
  static const String _baseUrl = 'https://api.openweathermap.org/data/2.5';

  // Get current weather for a location
  static Future<Map<String, dynamic>?> getCurrentWeather(
      double lat, double lon) async {
    try {
      final response = await http.get(
        Uri.parse(
            '$_baseUrl/weather?lat=$lat&lon=$lon&appid=$_apiKey&units=metric'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        print('Weather API Error: ${response.statusCode}');
        return _getMockWeatherData();
      }
    } catch (e) {
      print('Weather Service Error: $e');
      return _getMockWeatherData();
    }
  }

  // Get 5-day weather forecast
  static Future<List<Map<String, dynamic>>> getWeatherForecast(
      double lat, double lon) async {
    try {
      final response = await http.get(
        Uri.parse(
            '$_baseUrl/forecast?lat=$lat&lon=$lon&appid=$_apiKey&units=metric'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return List<Map<String, dynamic>>.from(data['list']);
      } else {
        return _getMockForecastData();
      }
    } catch (e) {
      print('Forecast Service Error: $e');
      return _getMockForecastData();
    }
  }

  // Mock data for when API is not available
  static Map<String, dynamic> _getMockWeatherData() {
    return {
      'main': {
        'temp': 28.5,
        'feels_like': 31.2,
        'humidity': 65,
        'pressure': 1013,
      },
      'weather': [
        {
          'main': 'Clear',
          'description': 'clear sky',
          'icon': '01d',
        }
      ],
      'wind': {'speed': 3.2, 'deg': 180},
      'visibility': 10000,
      'dt': DateTime.now().millisecondsSinceEpoch ~/ 1000,
    };
  }

  static List<Map<String, dynamic>> _getMockForecastData() {
    return List.generate(5, (index) {
      final date = DateTime.now().add(Duration(days: index + 1));
      return {
        'dt': date.millisecondsSinceEpoch ~/ 1000,
        'main': {
          'temp': 25 + (index * 2),
          'humidity': 60 + (index * 5),
        },
        'weather': [
          {
            'main': index % 2 == 0 ? 'Clear' : 'Clouds',
            'description': index % 2 == 0 ? 'clear sky' : 'few clouds',
            'icon': index % 2 == 0 ? '01d' : '02d',
          }
        ],
        'wind': {'speed': 2.0 + (index * 0.5)},
      };
    });
  }

  // Get weather alerts and recommendations for farmers
  static List<Map<String, dynamic>> getWeatherAlerts(
      Map<String, dynamic> weatherData) {
    List<Map<String, dynamic>> alerts = [];
    final temp = weatherData['main']['temp'];
    final humidity = weatherData['main']['humidity'];
    final windSpeed = weatherData['wind']['speed'];
    final weatherMain = weatherData['weather'][0]['main'];

    // Temperature alerts
    if (temp > 35) {
      alerts.add({
        'type': 'warning',
        'title': 'High Temperature Alert',
        'message': 'Temperature is above 35°C. Ensure proper irrigation and shade for crops.',
        'icon': '🌡️',
        'priority': 'high',
      });
    } else if (temp < 15) {
      alerts.add({
        'type': 'warning',
        'title': 'Low Temperature Alert',
        'message': 'Temperature is below 15°C. Protect sensitive crops from frost.',
        'icon': '❄️',
        'priority': 'high',
      });
    }

    // Humidity alerts
    if (humidity > 80) {
      alerts.add({
        'type': 'info',
        'title': 'High Humidity',
        'message': 'High humidity detected. Watch for fungal diseases and ensure proper ventilation.',
        'icon': '💧',
        'priority': 'medium',
      });
    } else if (humidity < 30) {
      alerts.add({
        'type': 'warning',
        'title': 'Low Humidity',
        'message': 'Low humidity detected. Increase irrigation frequency.',
        'icon': '🏜️',
        'priority': 'medium',
      });
    }

    // Wind alerts
    if (windSpeed > 10) {
      alerts.add({
        'type': 'warning',
        'title': 'Strong Winds',
        'message': 'Strong winds detected. Secure structures and protect young plants.',
        'icon': '💨',
        'priority': 'high',
      });
    }

    // Weather-specific alerts
    if (weatherMain == 'Rain') {
      alerts.add({
        'type': 'info',
        'title': 'Rain Alert',
        'message': 'Rain expected. Adjust irrigation schedule and protect crops if needed.',
        'icon': '🌧️',
        'priority': 'medium',
      });
    }

    return alerts;
  }

  // Get farming recommendations based on weather
  static List<String> getFarmingRecommendations(
      Map<String, dynamic> weatherData) {
    List<String> recommendations = [];
    final temp = weatherData['main']['temp'];
    final humidity = weatherData['main']['humidity'];
    final weatherMain = weatherData['weather'][0]['main'];

    if (temp >= 25 && temp <= 35 && humidity >= 40 && humidity <= 70) {
      recommendations.add('Optimal conditions for most crops');
      recommendations.add('Good time for planting and transplanting');
    }

    if (weatherMain == 'Clear' && temp > 30) {
      recommendations.add('Apply mulch to retain soil moisture');
      recommendations.add('Water early morning or late evening');
    }

    if (humidity > 70) {
      recommendations.add('Monitor for pest and disease outbreaks');
      recommendations.add('Ensure good air circulation around plants');
    }

    if (temp < 20) {
      recommendations.add('Consider using row covers for sensitive crops');
      recommendations.add('Reduce watering frequency');
    }

    return recommendations;
  }
}

// Riverpod providers
final weatherServiceProvider = Provider<WeatherService>((ref) {
  return WeatherService();
});

final currentWeatherProvider = FutureProvider.family<Map<String, dynamic>?, Map<String, double>>((ref, coordinates) async {
  return WeatherService.getCurrentWeather(coordinates['lat']!, coordinates['lon']!);
});

final weatherForecastProvider = FutureProvider.family<List<Map<String, dynamic>>, Map<String, double>>((ref, coordinates) async {
  return WeatherService.getWeatherForecast(coordinates['lat']!, coordinates['lon']!);
});
