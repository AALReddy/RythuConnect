import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../services/weather_service.dart';

class WeatherMonitoringScreen extends ConsumerStatefulWidget {
  const WeatherMonitoringScreen({super.key});

  @override
  ConsumerState<WeatherMonitoringScreen> createState() => _WeatherMonitoringScreenState();
}

class _WeatherMonitoringScreenState extends ConsumerState<WeatherMonitoringScreen> {
  Position? _currentPosition;
  Map<String, double> _coordinates = {'lat': 17.3850, 'lon': 78.4867}; // Default to Hyderabad
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    try {
      final permission = await Permission.location.request();
      if (permission.isGranted) {
        final position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high,
        );
        setState(() {
          _currentPosition = position;
          _coordinates = {'lat': position.latitude, 'lon': position.longitude};
          _isLoading = false;
        });
      } else {
        setState(() {
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/farming.jpeg'),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.black.withValues(alpha: 0.2),
              Colors.black.withValues(alpha: 0.6),
            ],
          ),
        ),
        child: SafeArea(
          child: _isLoading
              ? const Center(child: CircularProgressIndicator(color: Colors.white))
              : RefreshIndicator(
                  onRefresh: _getCurrentLocation,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHeader(),
                        const SizedBox(height: 20),
                        _buildCurrentWeather(),
                        const SizedBox(height: 20),
                        _buildWeatherAlerts(),
                        const SizedBox(height: 20),
                        _buildForecast(),
                        const SizedBox(height: 20),
                        _buildFarmingRecommendations(),
                        const SizedBox(height: 100), // Bottom padding for navbar
                      ],
                    ),
                  ),
                ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Icon(Icons.wb_sunny, size: 32, color: Colors.orange),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Weather Monitoring',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                Text(
                  _currentPosition != null
                      ? 'Location: ${_currentPosition!.latitude.toStringAsFixed(2)}, ${_currentPosition!.longitude.toStringAsFixed(2)}'
                      : 'Location: Default (Hyderabad)',
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: _getCurrentLocation,
            icon: const Icon(Icons.refresh, color: Colors.green),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 500.ms).slideX(begin: -0.2);
  }

  Widget _buildCurrentWeather() {
    return Consumer(
      builder: (context, ref, child) {
        final weatherAsync = ref.watch(currentWeatherProvider(_coordinates));
        
        return weatherAsync.when(
          data: (weatherData) {
            if (weatherData == null) return const SizedBox();
            
            final temp = weatherData['main']['temp']?.toDouble() ?? 0.0;
            final feelsLike = weatherData['main']['feels_like']?.toDouble() ?? temp;
            final humidity = weatherData['main']['humidity'] ?? 0;
            final pressure = weatherData['main']['pressure'] ?? 0;
            final windSpeed = weatherData['wind']['speed'] ?? 0.0;
            final weather = weatherData['weather'][0];
            final description = weather['description'] ?? '';
            final icon = weather['icon'] ?? '01d';

            return Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.blue.shade50,
                    Colors.blue.shade100,
                    Colors.cyan.shade50,
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withValues(alpha: 0.2),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  '${temp.toStringAsFixed(1)}°C',
                                  style: TextStyle(
                                    fontSize: 56,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue.shade800,
                                    shadows: [
                                      Shadow(
                                        color: Colors.blue.withValues(alpha: 0.3),
                                        offset: const Offset(0, 2),
                                        blurRadius: 4,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.orange.withValues(alpha: 0.2),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    'Feels like ${feelsLike.toStringAsFixed(1)}°C',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.orange.shade700,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              description.toUpperCase(),
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.blue.shade600,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 1.2,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Icon(Icons.location_on, size: 16, color: Colors.grey.shade600),
                                const SizedBox(width: 4),
                                Text(
                                  _currentPosition != null
                                      ? 'Current Location'
                                      : 'Hyderabad, India',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.blue.shade100, Colors.cyan.shade100],
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.blue.withValues(alpha: 0.2),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Image.network(
                          'https://openweathermap.org/img/wn/$icon@2x.png',
                          width: 100,
                          height: 100,
                          errorBuilder: (context, error, stackTrace) {
                            return Icon(Icons.wb_sunny, size: 80, color: Colors.orange.shade600);
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.8),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.blue.withValues(alpha: 0.2)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildWeatherMetric('Humidity', '$humidity%', Icons.water_drop, Colors.blue),
                        _buildWeatherMetric('Pressure', '${pressure}hPa', Icons.compress, Colors.green),
                        _buildWeatherMetric('Wind', '${windSpeed.toStringAsFixed(1)}m/s', Icons.air, Colors.orange),
                      ],
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 700.ms).slideY(begin: 0.2);
          },
          loading: () => Container(
            padding: const EdgeInsets.all(40),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.95),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(
              child: Column(
                children: [
                  CircularProgressIndicator(color: Colors.green),
                  SizedBox(height: 16),
                  Text('Loading weather data...'),
                ],
              ),
            ),
          ),
          error: (error, stack) => _buildErrorWidget(),
        );
      },
    );
  }

  Widget _buildWeatherMetric(String label, String value, IconData icon, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12, 
            color: Colors.grey.shade600,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildWeatherAlerts() {
    return Consumer(
      builder: (context, ref, child) {
        final weatherAsync = ref.watch(currentWeatherProvider(_coordinates));
        
        return weatherAsync.when(
          data: (weatherData) {
            if (weatherData == null) return const SizedBox();
            
            final alerts = WeatherService.getWeatherAlerts(weatherData);
            if (alerts.isEmpty) return const SizedBox();

            return Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.warning, color: Colors.orange, size: 24),
                      SizedBox(width: 8),
                      Text(
                        'Weather Alerts',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.orange,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ...alerts.map((alert) => _buildAlertCard(alert)).toList(),
                ],
              ),
            ).animate().fadeIn(duration: 900.ms);
          },
          loading: () => const SizedBox(),
          error: (error, stack) => const SizedBox(),
        );
      },
    );
  }

  Widget _buildAlertCard(Map<String, dynamic> alert) {
    Color bgColor = Colors.blue.withValues(alpha: 0.1);
    if (alert['priority'] == 'high') {
      bgColor = Colors.red.withValues(alpha: 0.1);
    } else if (alert['priority'] == 'medium') {
      bgColor = Colors.orange.withValues(alpha: 0.1);
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: alert['priority'] == 'high' ? Colors.red : Colors.orange,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Text(alert['icon'], style: const TextStyle(fontSize: 24)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  alert['title'],
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  alert['message'],
                  style: const TextStyle(fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildForecast() {
    return Consumer(
      builder: (context, ref, child) {
        final forecastAsync = ref.watch(weatherForecastProvider(_coordinates));
        
        return forecastAsync.when(
          data: (forecastData) {
            if (forecastData.isEmpty) return const SizedBox();

            return Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.calendar_today, color: Colors.blue, size: 24),
                      SizedBox(width: 8),
                      Text(
                        '5-Day Forecast',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ...forecastData.take(5).map((day) => _buildForecastDay(day)).toList(),
                ],
              ),
            ).animate().fadeIn(duration: 1100.ms);
          },
          loading: () => const SizedBox(),
          error: (error, stack) => const SizedBox(),
        );
      },
    );
  }

  Widget _buildForecastDay(Map<String, dynamic> day) {
    final date = DateTime.fromMillisecondsSinceEpoch(day['dt'] * 1000);
    final temp = day['main']['temp']?.toDouble() ?? 0.0;
    final weather = day['weather'][0];
    final description = weather['description'] ?? '';
    final icon = weather['icon'] ?? '01d';

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              '${date.day}/${date.month}',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(description.toUpperCase()),
          ),
          Expanded(
            flex: 1,
            child: Image.network(
              'https://openweathermap.org/img/wn/$icon.png',
              width: 30,
              height: 30,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.wb_sunny, size: 20, color: Colors.orange);
              },
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              '${temp.toStringAsFixed(0)}°C',
              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFarmingRecommendations() {
    return Consumer(
      builder: (context, ref, child) {
        final weatherAsync = ref.watch(currentWeatherProvider(_coordinates));
        
        return weatherAsync.when(
          data: (weatherData) {
            if (weatherData == null) return const SizedBox();
            
            final recommendations = WeatherService.getFarmingRecommendations(weatherData);

            return Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.lightbulb, color: Colors.green, size: 24),
                      SizedBox(width: 8),
                      Text(
                        'Farming Recommendations',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ...recommendations.map((rec) => _buildRecommendationItem(rec)).toList(),
                ],
              ),
            ).animate().fadeIn(duration: 1300.ms);
          },
          loading: () => const SizedBox(),
          error: (error, stack) => const SizedBox(),
        );
      },
    );
  }

  Widget _buildRecommendationItem(String recommendation) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.green.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.green.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Colors.green, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              recommendation,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorWidget() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Column(
        children: [
          Icon(Icons.error, size: 48, color: Colors.red),
          SizedBox(height: 16),
          Text(
            'Unable to fetch weather data',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'Please check your internet connection and try again.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
