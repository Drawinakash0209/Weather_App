import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/weather_model.dart';

class WeatherService {
  static const String _apiKey = '1d14f98cc92606a8eb76111e78418f19';
  static const String _baseUrl = 'https://api.openweathermap.org/data/2.5';

  Future<WeatherModel> getWeatherByLocation(double lat, double lon) async {
    final uri = Uri.parse(
      '$_baseUrl/weather?lat=$lat&lon=$lon&units=metric&appid=$_apiKey',
    );

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final json = response.body;
      return WeatherModel.fromJson(jsonDecode(json));
    } else {
      throw Exception('Failed to load weather data');
    }
  }
}
