class WeatherModel {
  final String cityName;
  final double temperature;
  final String description;
  final String icon;
  final int humidity;
  final double windSpeed;

  WeatherModel({
    required this.cityName,
    required this.temperature,
    required this.description,
    required this.icon,
    required this.humidity,
    required this.windSpeed,
  });

  // TODO: parse the API JSON response and return a WeatherModel
  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    throw UnimplementedError();
  }
}
