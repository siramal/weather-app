import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService {
  final String apiKey;
  final String baseUrl =
      'https://api.openweathermap.org/data/2.5/weather';

  WeatherService({required this.apiKey});

  // Fungsi untuk ambil data cuaca dari API
  Future<Map<String, dynamic>> fetchWeatherRaw(String city) async {
    try {
      final url = Uri.parse(
        '$baseUrl?q=${Uri.encodeComponent(city)}&appid=$apiKey&units=metric',
      );

      final resp = await http.get(url); // kirim request ke server

      if (resp.statusCode == 200) {
        // Ubah JSON string -> Map
        return json.decode(resp.body) as Map<String, dynamic>;
      } else {
        // Kalau gagal, cetak error response juga biar lebih jelas
        print("Error ${resp.statusCode}: ${resp.reasonPhrase}");
        print("Response body: ${resp.body}");
        throw Exception('Gagal ambil data: ${resp.statusCode}');
      }
    } catch (e) {
      // Tangkap error selain status code, misalnya koneksi gagal
      print("Terjadi error saat fetchWeatherRaw(\$city): \$e");
      rethrow; // lempar lagi biar bisa ditangani di UI
    }
  }
}
