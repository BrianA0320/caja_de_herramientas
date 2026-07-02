import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PokemonScreen extends StatefulWidget {
  const PokemonScreen({super.key});

  @override
  State<PokemonScreen> createState() => _PokemonScreenState();
}

class _PokemonScreenState extends State<PokemonScreen> {
  final TextEditingController _controller = TextEditingController(text: 'pikachu');
  String? _pokemonName;
  String? _spriteUrl;
  int? _baseExperience;
  List<String> _abilities = [];
  bool _isLoading = false;
  String _errorMessage = '';

  void _searchPokemon() async {
    final searchTxt = _controller.text.trim().toLowerCase();
    if (searchTxt.isEmpty) return;

    setState(() {
      _isLoading = true;
      _errorMessage = '';
      _pokemonName = null;
      _spriteUrl = null;
      _abilities = [];
    });

    final url = Uri.parse('https://pokeapi.co/api/v2/pokemon/$searchTxt');

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        
        // Extraer habilidades
        final abList = data['abilities'] as List;
        final names = abList.map((item) => item['ability']['name'].toString().toUpperCase()).toList();

        setState(() {
          _pokemonName = data['name'].toString().toUpperCase();
          _spriteUrl = data['sprites']['front_default'];
          _baseExperience = data['base_experience'];
          _abilities = names;
          _isLoading = false;
        });
      } else {
        setState(() {
          _errorMessage = 'No se encontró el Pokémon. Revisa el nombre.';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Error de conexión al buscar.';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Text(
                'Pokédex - Buscador de Pokémon',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.redAccent),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _controller,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Nombre del Pokémon',
                  hintText: 'Ej: pikachu, charizard, ditto',
                ),
              ),
              const SizedBox(height: 15),
              _isLoading
                  ? const CircularProgressIndicator()
                  : ElevatedButton.icon(
                      onPressed: _searchPokemon,
                      icon: const Icon(Icons.catching_pokemon),
                      label: const Text('Buscar Pokémon'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent,
                        foregroundColor: Colors.white,
                      ),
                    ),
              const SizedBox(height: 25),
              if (_errorMessage.isNotEmpty)
                Text(_errorMessage, style: const TextStyle(color: Colors.red, fontSize: 16)),
              
              if (_pokemonName != null)
                Card(
                  elevation: 6,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: LinearGradient(
                        colors: [Colors.red.shade400, Colors.red.shade700],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                          _pokemonName!,
                          style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                        const SizedBox(height: 10),
                        if (_spriteUrl != null)
                          Container(
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: Image.network(_spriteUrl!, height: 130, width: 130),
                          ),
                        const SizedBox(height: 15),
                        Text(
                          'Experiencia Base: $_baseExperience',
                          style: const TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(height: 15),
                        const Text(
                          'HABILIDADES:',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.yellow),
                        ),
                        const SizedBox(height: 5),
                        Wrap(
                          spacing: 8,
                          children: _abilities.map((ability) {
                            return Chip(
                              label: Text(ability, style: const TextStyle(fontWeight: FontWeight.bold)),
                              backgroundColor: Colors.white,
                            );
                          }).toList(),
                        )
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}