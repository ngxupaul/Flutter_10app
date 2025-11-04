import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

class WeatherAppScreen extends StatefulWidget {
  const WeatherAppScreen({super.key});

  @override
  State<WeatherAppScreen> createState() => _WeatherAppScreenState();
}

class _WeatherAppScreenState extends State<WeatherAppScreen> {
  String _status = 'Tap to get weather via geolocation';
  Map<String, dynamic>? _weather;
  final TextEditingController _lat = TextEditingController();
  final TextEditingController _lon = TextEditingController();

  Future<void> _getWeatherByLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        setState(() => _status = 'Location services are disabled');
        return;
      }
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          setState(() => _status = 'Location permission denied');
          return;
        }
      }
      if (permission == LocationPermission.deniedForever) {
        setState(() => _status = 'Location permission permanently denied');
        return;
      }
      final pos = await Geolocator.getCurrentPosition();
      await _fetchWeather(pos.latitude, pos.longitude);
    } catch (e) {
      setState(() => _status = 'Error: $e');
    }
  }

  Future<void> _fetchWeather(double lat, double lon) async {
    setState(() => _status = 'Loading...');
    final uri = Uri.parse(
        'https://api.open-meteo.com/v1/forecast?latitude=$lat&longitude=$lon&current=temperature_2m,relative_humidity_2m,apparent_temperature,weather_code&hourly=temperature_2m');
    final resp = await http.get(uri);
    if (resp.statusCode != 200) {
      setState(() => _status = 'HTTP ${resp.statusCode}');
      return;
    }
    final data = json.decode(resp.body) as Map<String, dynamic>;
    setState(() {
      _weather = data;
      _status = 'Done';
    });
  }

  @override
  Widget build(BuildContext context) {
    final current = _weather?['current'] as Map<String, dynamic>?;
    return Scaffold(
      appBar: AppBar(title: const Text('Weather (Geolocation + Open-Meteo)')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _lat,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Latitude (optional manual input)'
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _lon,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Longitude (optional manual input)'
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                ElevatedButton(
                  onPressed: _getWeatherByLocation,
                  child: const Text('Use Geolocation'),
                ),
                OutlinedButton(
                  onPressed: () {
                    final lat = double.tryParse(_lat.text.trim());
                    final lon = double.tryParse(_lon.text.trim());
                    if (lat != null && lon != null) {
                      _fetchWeather(lat, lon);
                    }
                  },
                  child: const Text('Fetch by Lat/Lon'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(_status),
            const SizedBox(height: 12),
            if (current != null)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Temperature: ${current['temperature_2m']} °C'),
                      Text('Feels like: ${current['apparent_temperature']} °C'),
                      Text('Humidity: ${current['relative_humidity_2m']}%'),
                      Text('Code: ${current['weather_code']}'),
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


