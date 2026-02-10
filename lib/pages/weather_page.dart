import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:weather/widget/card_widget.dart';
import 'package:weather/services/weather_service.dart';
import 'package:lottie/lottie.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  Map<String, dynamic> _weatherData = {};
  bool _isLoading = false;
  String? _errorMessage;

  Future<void> _getWeather(String city) async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final service = WeatherService(
        apiKey: "994f7d24db0537a54f5bcf6c16c4ff88",
      ); //API KEY KALO PUNYA SENDIRI BOLEH DIPAKE YAA
      final data = await service.fetchWeatherRaw(city);

      setState(() {
        _weatherData = data;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  String getWeatherAnimation() {
    final main = _weatherData["weather"]?[0]?["main"].toString().toLowerCase();

    switch (main) {
      case "clear":
        return "assets/icon/sunny.json";
      case "clouds":
        return "assets/icon/cloudy.json";
      case "rain":
        return "assets/icon/rainy.json";
      case "thunderstorm":
        return "assets/icon/storm.json";
      case "snow":
        return "assets/icon/snowy.json";
      case "mist":
        return "assets/icon/foggy.json";
      case "fog":
        return "assets/icon/foggy.json";
      case "haze":
        return "assets/icon/foggy.json";
      default:
        return "assets/icon/sunny.json";
    }
  }

  LinearGradient getBackgroundGradient() {
    final condition =
        _weatherData?["weather"]?[0]?["main"]?.toString().toLowerCase() ?? "";

    switch (condition) {
      case "clear":
        return const LinearGradient(
          colors: [Color(0xFF2193b0), Color(0xFF6dd5ed)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      case "clouds":
        return LinearGradient(
          colors: [Colors.blueGrey.shade300, Colors.blueGrey.shade100],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      case "rain":
        return LinearGradient(
          colors: [Colors.indigo.shade800, Colors.blueGrey.shade600],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      case "thunderstorm":
        return const LinearGradient(
          colors: [Color(0xFF373B44), Color(0xFF4286f4)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      case "snow":
        return const LinearGradient(
          colors: [Colors.white, Colors.blueAccent],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      case "mist":
      case "fog":
      case "haze":
        return LinearGradient(
          colors: [Colors.grey.shade400, Colors.grey.shade200],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      default:
        return const LinearGradient(
          colors: [Colors.grey, Colors.white],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: getBackgroundGradient()),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Center(
              child: _isLoading
                  ? const CircularProgressIndicator()
                  : SingleChildScrollView(
                      child: Column(
                        children: [
                // Search bar
                Container(
                  margin: const EdgeInsets.only(top: 10),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(40),
                    gradient: LinearGradient(
                      colors: [
                        Colors.white.withValues(alpha: 0.9),
                        Colors.white.withValues(alpha: 0.7),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: TextField(
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                    cursorColor: Colors.blueAccent,
                    onSubmitted: (value) {
                      if (value.isNotEmpty) {
                        _getWeather(value);
                      }
                    },
                    decoration: InputDecoration(
                      prefixIcon: const Icon(
                        Icons.search_rounded,
                        color: Colors.blueAccent,
                        size: 26,
                      ),
                      hintText: "Search your city...",
                      hintStyle: GoogleFonts.poppins(
                        color: Colors.grey.shade500,
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                      border: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 14,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 60),
                // City name
                Text(
                  _weatherData["name"] ?? "city not defined",
                  style: GoogleFonts.poppins(
                    fontSize: 35,
                    height: 1.2,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 20),
                // Weather animation & temperature
                Column(
                  children: [
                    SizedBox(
                      height: 220,
                      width: 220,
                      child: Lottie.asset(getWeatherAnimation()),
                    ),
                    // Temperature
                    Text(
                  _weatherData?["main"]?["temp"] != null
                      ? "${_weatherData!["main"]["temp"].round()}°"
                      : "--°",
                      style: GoogleFonts.poppins(
                        fontSize: 100,
                        fontWeight: FontWeight.w600,
                        height: 1,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                // Description
                Text(
                  _weatherData["weather"]?[0]?["main"] ?? "--",
                  style: GoogleFonts.poppins(
                    fontSize: 28,
                    height: 1.2,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 30),
                // Info cards
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InfoCard(
                      icon: Icons.water_drop,
                      iconColor: Colors.blue,
                      value: _weatherData?["main"]?["humidity"] != null
                          ? "${_weatherData!["main"]["humidity"]}%"
                          : "--",
                      label: "Humidity",
                      valueSize: 20,
                      labelSize: 14,
                    ),
                    InfoCard(
                      icon: Icons.air,
                      iconColor: Colors.green,
                      value: _weatherData?["wind"]?["speed"] != null
                          ? "${_weatherData!["wind"]["speed"]} km/h"
                          : "--",
                      label: "Wind",
                      valueSize: 12,
                      labelSize: 14,
                    ),
                    InfoCard(
                      icon: Icons.thermostat,
                      iconColor: Colors.red,
                      value: _weatherData?["main"]?["feels_like"] != null
                          ? "${_weatherData!["main"]["feels_like"].round()}°C"
                          : "--",
                      label: "Feels like",
                      valueSize: 20,
                      labelSize: 14,
                    ),
                  ],
                ),
                        ],
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}