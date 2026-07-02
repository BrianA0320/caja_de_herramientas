import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  double? _temperature;
  String _weatherStatus = 'Cargando clima...';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchWeather();
  }

  Future<void> _fetchWeather() async {
    // Coordenadas de Santo Domingo, República Dominicana
    final url = Uri.parse(
        'https://api.open-meteo.com/v1/forecast?latitude=18.4861&longitude=-69.9312&current_weather=true');

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final current = data['current_weather'];
        
        setState(() {
          _temperature = current['temperature'];
          _weatherStatus = _interpretWeatherCode(current['weathercode']);
          _isLoading = false;
        });
      } else {
        setState(() {
          _weatherStatus = 'No se pudo obtener el clima';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _weatherStatus = 'Error de conexión';
        _isLoading = false;
      });
    }
  }

  // Traducción de los códigos climáticos que devuelve el API internacional
  String _interpretWeatherCode(int code) {
    if (code == 0) return 'Cielo despejado ☀️';
    if (code >= 1 && code <= 3) return 'Parcialmente nublado 🌤️';
    if (code >= 45 && code <= 48) return 'Neblina 🌫️';
    if (code >= 51 && code <= 65) return 'Llovizna o Lluvia ligera 🌧️';
    if (code >= 71 && code <= 77) return 'Nieve ligera ❄️';
    if (code >= 80 && code <= 82) return 'Chubascos de lluvia 🌦️';
    if (code >= 95 && code <= 99) return 'Tormenta eléctrica ⛈️';
    return 'Clima variable ⛅';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _isLoading
            ? const CircularProgressIndicator()
            : Padding(
                padding: const EdgeInsets.all(20.0),
                child: Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  child: Padding(
                    padding: const EdgeInsets.all(30.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.cloud_queue, size: 80, color: Colors.indigo),
                        const SizedBox(height: 20),
                        const Text(
                          'Santo Domingo, RD',
                          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          '${_temperature ?? 0}°C',
                          style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w900, color: Colors.indigo),
                        ),
                        const SizedBox(height: 15),
                        Text(
                          _weatherStatus,
                        textAlign: TextAlign.center, // <-- Agrégale el "TextAlign." antes del center con minúscula                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500, color: Colors.grey),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          'Fecha: Miércoles, 1 de julio de 2026',
                          style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
        ),
    );
  }
}