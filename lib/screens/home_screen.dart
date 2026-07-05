import 'package:flutter/material.dart';
import '../services/weather_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController cityController = TextEditingController();
  final WeatherService weatherService = WeatherService();

  Map<String, dynamic>? weatherData;
  bool isLoading = false;
  String error = "";

  void getWeather() async {
    if (cityController.text.isEmpty) return;

    setState(() {
      isLoading = true;
      error = "";
    });

    try {
      final data = await weatherService.getWeather(cityController.text);

      setState(() {
        weatherData = data;
      });
    } catch (e) {
      setState(() {
        error = "City not found!";
      });
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Weather App"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: cityController,
              decoration: const InputDecoration(
                labelText: "Enter City",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: getWeather,
              child: const Text("Search"),
            ),
            const SizedBox(height: 20),

            if (isLoading)
              const CircularProgressIndicator(),

            if (error.isNotEmpty)
              Text(
                error,
                style: const TextStyle(color: Colors.red),
              ),

            if (weatherData != null)
              Card(
                elevation: 5,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        weatherData!["name"],
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "${weatherData!["main"]["temp"]} °C",
                        style: const TextStyle(fontSize: 22),
                      ),
                      Text(weatherData!["weather"][0]["main"]),
                      Text(
                          "Humidity: ${weatherData!["main"]["humidity"]}%"),
                      Text(
                          "Wind Speed: ${weatherData!["wind"]["speed"]} m/s"),
                      Text(
                          "Feels Like: ${weatherData!["main"]["feels_like"]} °C"),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}