import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;

/// ===============================
/// MAIN
/// ===============================
Future<void> main() async {
  print("=== Advanced Weather App ===\n");

  try {
    await showLoading();

    await displayWeatherReport();

    await displayForecast();

    await displayHourlyTemperature();

    print("\nWeather app completed successfully!");
  } catch (e) {
    print("\n Error occurred: $e");
  }
}

/// ===============================
/// LOADING ANIMATION
/// ===============================
Future<void> showLoading() async {
  print("Loading weather data...");
  for (int i = 0; i < 3; i++) {
    await Future.delayed(Duration(milliseconds: 400));
    print(".");
  }
  print("");
}

/// ===============================
/// REAL WEATHER API
/// ===============================
Future<Map<String, dynamic>> fetchRealWeather() async {
  final url = Uri.parse(
      "https://api.open-meteo.com/v1/forecast?latitude=-1.95&longitude=30.06&current_weather=true");

  final response = await http.get(url);

  if (response.statusCode == 200) {
    return jsonDecode(response.body);
  } else {
    throw Exception("Failed to fetch real weather data");
  }
}

/// ===============================
/// ERROR SIMULATION
/// ===============================
void simulateRandomError() {
  if (Random().nextInt(10) < 2) {
    throw Exception("Random network failure!");
  }
}

/// ===============================
/// WEATHER REPORT (Parallel Loading)
/// ===============================
Future<void> displayWeatherReport() async {
  print("\n=== Weather Report ===");

  simulateRandomError();

  final data = await fetchRealWeather();

  String weather = data["current_weather"]["weathercode"].toString();
  double temperature = data["current_weather"]["temperature"];

  var results = await Future.wait([
    fetchHumidity(),
    fetchWindSpeed(),
  ]);

  int humidity = results[0] as int;
  double windSpeed = results[1] as double;

  print("Temperature: ${temperature}°C");
  print("Humidity: $humidity%");
  print("Wind Speed: ${windSpeed} km/h");
  print("Weather Code: $weather");
  print("=======================");
}

/// ===============================
/// EXTRA PARALLEL FUNCTIONS
/// ===============================
Future<int> fetchHumidity() async {
  await Future.delayed(Duration(seconds: 1));
  return 65;
}

Future<double> fetchWindSpeed() async {
  await Future.delayed(Duration(seconds: 1));
  return 12.5;
}

/// ===============================
/// 5-DAY FORECAST STREAM
/// ===============================
Stream<String> forecastStream() async* {
  var forecasts = [
    "Partly Cloudy",
    "Rainy",
    "Sunny",
    "Cloudy",
    "Sunny",
  ];

  for (var forecast in forecasts) {
    await Future.delayed(Duration(seconds: 1));
    yield forecast;
  }
}

Future<void> displayForecast() async {
  print("\n=== 5-Day Forecast ===");

  int day = 1;

  await for (String forecast in forecastStream()) {
    DateTime date =
        DateTime.now().add(Duration(days: day - 1));

    print(
        "Day $day (${date.day}/${date.month}): $forecast");

    day++;
  }

  print("Forecast complete!");
}

/// ===============================
/// HOURLY TEMPERATURE STREAM
/// ===============================
Stream<int> temperatureStream() async* {
  var temps = [28, 29, 30, 27, 26, 25];

  for (var temp in temps) {
    await Future.delayed(Duration(seconds: 1));
    yield temp;
  }
}

Future<void> displayHourlyTemperature() async {
  print("\n=== Hourly Temperature ===");

  await for (int temp in temperatureStream()) {
    print("Temp: $temp°C");
  }
}