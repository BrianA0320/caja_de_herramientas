import 'package:flutter/material.dart';
import '../services/api_service.dart';

class GenderScreen extends StatefulWidget {
  const GenderScreen({super.key});

  @override
  State<GenderScreen> createState() => _GenderScreenState();
}

class _GenderScreenState extends State<GenderScreen> {
  final TextEditingController _controller = TextEditingController();
  String _genderResult = '';
  Color _backgroundColor = Colors.white;
  bool _isLoading = false;

  void _predictGender() async {
    if (_controller.text.trim().isEmpty) return;

    setState(() {
      _isLoading = true;
    });

    final data = await ApiService.getGender(_controller.text.trim());

    setState(() {
      _isLoading = false;
      if (data != null && data['gender'] != null) {
        _genderResult = data['gender']; // 'male' o 'female'
        
        // Condición solicitada por el profesor: azul para masculino, rosa para femenino
        if (_genderResult == 'male') {
          _backgroundColor = Colors.blue.shade100;
        } else {
          _backgroundColor = Colors.pink.shade100;
        }
      } else {
        _genderResult = 'No determinado';
        _backgroundColor = Colors.grey.shade200;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor, // El color cambia dinámicamente
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Predice el Género por el Nombre',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Introduce un nombre',
                fillColor: Colors.white,
                filled: true,
              ),
            ),
            const SizedBox(height: 20),
            _isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: _predictGender,
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo, foregroundColor: Colors.white),
                    child: const Text('Predecir'),
                  ),
            const SizedBox(height: 40),
            if (_genderResult.isNotEmpty)
              Text(
                'Género: ${_genderResult == 'male' ? 'Masculino 🧑' : _genderResult == 'female' ? 'Femenino 👩' : 'Desconocido'}',
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
          ],
        ),
      ),
    );
  }
}