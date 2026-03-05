import '../models/weather_model.dart';

class WeatherService {
  static const String _apiKey = 'YOUR_API_KEY_HERE';
  static const String _baseUrl = 'https://api.openweathermap.org/data/2.5';

  // TODO: make an HTTP GET request and return a WeatherModel
  Future<WeatherModel> getWeatherByLocation(double lat, double lon) async {
    throw UnimplementedError();
  }
}
