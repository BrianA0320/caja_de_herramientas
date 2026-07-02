import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // 1. Predictor de Género
  static Future<Map<String, dynamic>?> getGender(String name) async {
    final url = Uri.parse('https://api.genderize.io/?name=$name');
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
    } catch (e) {
      print('Error en getGender: $e');
    }
    return null;
  }

  // 2. Predictor de Edad
  static Future<Map<String, dynamic>?> getAge(String name) async {
    final url = Uri.parse('https://api.agify.io/?name=$name');
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
    } catch (e) {
      print('Error en getAge: $e');
    }
    return null;
  }

  // 3. Universidades por País
  static Future<List<dynamic>?> getUniversities(String country) async {
    final formattedCountry = country.trim().replaceAll(' ', '+');
    final url = Uri.parse('https://adamix.net/proxy.php?country=$formattedCountry');
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
    } catch (e) {
      print('Error en getUniversities: $e');
    }
    return null;
  }
}