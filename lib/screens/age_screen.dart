import 'package:flutter/material.dart';
import '../services/api_service.dart';

class AgeScreen extends StatefulWidget {
  const AgeScreen({super.key});

  @override
  State<AgeScreen> createState() => _AgeScreenState();
}

class _AgeScreenState extends State<AgeScreen> {
  final TextEditingController _controller = TextEditingController();
  int? _age;
  String _status = '';
  String _imageUrl = '';
  bool _isLoading = false;

  void _predictAge() async {
    if (_controller.text.trim().isEmpty) return;

    setState(() {
      _isLoading = true;
      _age = null;
      _status = '';
      _imageUrl = '';
    });

    final data = await ApiService.getAge(_controller.text.trim());

    setState(() {
      _isLoading = false;
      if (data != null && data['age'] != null) {
        _age = data['age'];
        
        // Lógica de rangos de edad e imágenes alusivas
        if (_age! <= 30) {
          _status = 'Joven 🧑‍💻';
          _imageUrl = 'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=500&q=80'; // Foto de joven
        } else if (_age! <= 60) {
          _status = 'Adulto 💼';
          _imageUrl = 'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=500&q=80'; // Foto de adulto
        } else {
          _status = 'Anciano 🧓';
          _imageUrl = 'https://images.unsplash.com/photo-1581579438747-1dc8d1e0ca96?w=500&q=80'; // Foto de anciano
        }
      } else {
        _status = 'No se pudo determinar la edad';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              const Text(
                'Determina la Edad por el Nombre',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _controller,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Introduce un nombre',
                ),
              ),
              const SizedBox(height: 20),
              _isLoading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: _predictAge,
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo, foregroundColor: Colors.white),
                      child: const Text('Determinar Edad'),
                    ),
              const SizedBox(height: 30),
              if (_age != null) ...[
                Text(
                  'Edad estimada: $_age años',
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Text(
                  'Estado: $_status',
                  style: TextStyle(fontSize: 20, color: Colors.indigo.shade700, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 20),
                ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.network(
                    _imageUrl,
                    height: 250,
                    width: 250,
                    fit: BoxFit.cover,
                  ),
                ),
              ] else if (_status.isNotEmpty) ...[
                Text(_status, style: const TextStyle(fontSize: 18, color: Colors.red)),
              ]
            ],
          ),
        ),
      ),
    );
  }
}