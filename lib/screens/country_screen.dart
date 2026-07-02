import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../services/api_service.dart';

class CountryScreen extends StatefulWidget {
  const CountryScreen({super.key});

  @override
  State<CountryScreen> createState() => _CountryScreenState();
}

class _CountryScreenState extends State<CountryScreen> {
  final TextEditingController _controller = TextEditingController(text: 'Dominican Republic');
  List<dynamic> _universities = [];
  bool _isLoading = false;
  String _errorMessage = '';

  void _searchUniversities() async {
    if (_controller.text.trim().isEmpty) return;

    setState(() {
      _isLoading = true;
      _universities = [];
      _errorMessage = '';
    });

    final data = await ApiService.getUniversities(_controller.text.trim());

    setState(() {
      _isLoading = false;
      if (data != null) {
        _universities = data;
        if (_universities.isEmpty) {
          _errorMessage = 'No se encontraron universidades para este país.';
        }
      } else {
        _errorMessage = 'Error al conectar con el servidor.';
      }
    });
  }

  // Función para abrir la página web en el navegador del celular
  Future<void> _openWebPage(String urlString) async {
    // Si el link no viene con http, se lo agregamos para que no falle
    if (!urlString.startsWith('http://') && !urlString.startsWith('https://')) {
      urlString = 'https://$urlString';
    }
    
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo abrir el enlace: $urlString')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text(
              'Buscar Universidades por País',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'País (en inglés)',
                hintText: 'Ej: Dominican Republic, Canada, Spain',
              ),
            ),
            const SizedBox(height: 15),
            _isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton.icon(
                    onPressed: _searchUniversities,
                    icon: const Icon(Icons.search),
                    label: const Text('Buscar'),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo, foregroundColor: Colors.white),
                  ),
            const SizedBox(height: 20),
            if (_errorMessage.isNotEmpty)
              Text(_errorMessage, style: const TextStyle(color: Colors.red, fontSize: 16)),
            
            // Lista dinámica que se expande para ocupar el espacio restante
            Expanded(
              child: _universities.isEmpty
                  ? const Center(child: Text('Introduce un país y presiona buscar.'))
                  : ListView.builder(
                      itemCount: _universities.length,
                      itemBuilder: (context, index) {
                        final uni = _universities[index];
                        final name = uni['name'] ?? 'Sin nombre';
                        
                        // Dominios y páginas web suelen venir como listas en este API
                        final domains = (uni['domains'] as List?)?.join(', ') ?? 'No disponible';
                        final webPages = (uni['web_pages'] as List?)?.isNotEmpty == true 
                            ? uni['web_pages'][0] 
                            : '';

                        return Card(
                          elevation: 3,
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          child: ListTile(
                            title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 5),
                                Text('Dominio: $domains'),
                                if (webPages.isNotEmpty) ...[
                                  const SizedBox(height: 5),
                                  Text(
                                    'Sitio web: $webPages',
                                    style: const TextStyle(color: Colors.blue, decoration: TextDecoration.underline),
                                  ),
                                ],
                              ],
                            ),
                            trailing: webPages.isNotEmpty
                                ? IconButton(
                                    icon: const Icon(Icons.open_in_new, color: Colors.indigo),
                                    onPressed: () => _openWebPage(webPages),
                                  )
                                : null,
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}