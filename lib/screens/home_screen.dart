import 'package:flutter/material.dart';

import '../models/weather_model.dart';
import '../services/location_service.dart';
import '../services/weather_service.dart';
import '../widgets/weather_display.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _locationService = LocationService();
  final _weatherService = WeatherService();

  // non-final: _fetchWeather() will replace this with real data via setState
  // ignore: prefer_final_fields
  WeatherModel? _weather = WeatherModel(
    cityName: 'Your City',
    temperature: 28.0,
    description: 'clear sky',
    icon: '01d',
    humidity: 60,
    windSpeed: 3.5,
  );
  bool _isLoading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    // TODO: uncomment this once the services are implemented
    _fetchWeather();
  }

  Future<void> _fetchWeather() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      // TODO: get coordinates from LocationService
      final coords = await _locationService.getCurrentLocation();
      final weather = await _weatherService.getWeatherByLocation(
        coords.latitude,
        coords.longitude,
      );

      setState(() {
        _weather = weather;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString().replaceFirst('Exception: ', '');
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather App'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _isLoading ? null : _fetchWeather,
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: _buildBody(),
        ),
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text('Fetching your location...'),
        ],
      );
    }

    if (_error != null) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.location_off, size: 48, color: Colors.grey),
          const SizedBox(height: 16),
          Text(
            _error!,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.red),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _fetchWeather,
            child: const Text('Try Again'),
          ),
        ],
      );
    }

    if (_weather != null) {
      return WeatherDisplay(weather: _weather!);
    }

    return const SizedBox.shrink();
  }
}
