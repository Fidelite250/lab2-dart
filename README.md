<<<<<<< HEAD
# Dart Weather App
A Dart app that fetches weather data, shows a 5-day forecast and hourly temperatures, and demonstrates async programming, streams, and API integration
=======

A console-based weather application built using Dart.
This project demonstrates asynchronous programming concepts including:

async / await

Future

Future.wait

Stream

async* and yield

API integration

Error handling

Loading animation

 Features
 Real Weather API Integration

Fetches live weather data from the Open-Meteo API.

The app retrieves:

Current temperature

Weather code

 Parallel Data Fetching

Uses Future.wait() to load:

Humidity

Wind speed

This improves performance by running tasks simultaneously.

 Loading Animation

Displays a console loading animation while fetching weather data.

 Error Simulation

Randomly simulates network failures using Random().

Errors are handled using try-catch.

 5-Day Forecast (Stream)

Implements forecastStream() using:

async*

yield

await for

 Hourly Temperature Stream

Implements temperatureStream() to simulate hourly temperatures using streams.

🛠️ Technologies Used

Dart SDK (>= 3.0.0)

http package

Open-Meteo API

 Installation & Setup
1 Create Project
dart create lab2_weather
cd lab2_weather
2 Add HTTP Dependency
dart pub add http
3 Replace main.dart

Put the provided weather app code inside:

bin/main.dart
4 Run the App
dart run
📚 Concepts Demonstrated

Asynchronous programming

Futures and delayed execution

Streams and async generators

API consumption

JSON parsing

Error handling

Parallel execution

 Author

Fidelite Fabiola Munezero
Software Engineering Student 