import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/gender_screen.dart';
import 'screens/age_screen.dart';
import 'screens/country_screen.dart';
import 'screens/weather_screen.dart';
import 'screens/pokemon_screen.dart';
import 'screens/wp_screen.dart';
import 'screens/about_screen.dart';

void main() {
  runApp(const ToolboxApp());
}

class ToolboxApp extends StatelessWidget {
  const ToolboxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Caja de Herramientas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedDrawerIndex = 0;

  // Lista de todas las pantallas de la app
  final List<Widget> _screens = [
    const HomeScreen(),
    const GenderScreen(),
    const AgeScreen(),
    const CountryScreen(),
    const WeatherScreen(),
    const PokemonScreen(),
    const WordpressScreen(),
    const AboutScreen(),
  ];

  // Títulos que se mostrarán en la barra superior (AppBar)
  final List<String> _titles = [
    'Inicio - Caja de Herramientas',
    'Predecir Género',
    'Predecir Edad',
    'Universidades',
    'Clima en RD',
    'Pokédex',
    'Noticias WordPress',
    'Acerca de mí',
  ];

  _onSelectItem(int index) {
    setState(() {
      _selectedDrawerIndex = index;
    });
    Navigator.of(context).pop(); // Cierra el menú lateral automáticamente
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedDrawerIndex]),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.indigo),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.construction, size: 50, color: Colors.white),
                  SizedBox(height: 10),
                  Text(
                    'Toolbox App',
                    style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Inicio'),
              selected: _selectedDrawerIndex == 0,
              onTap: () => _onSelectItem(0),
            ),
            ListTile(
              leading: const Icon(Icons.wc),
              title: const Text('Predecir Género'),
              selected: _selectedDrawerIndex == 1,
              onTap: () => _onSelectItem(1),
            ),
            ListTile(
              leading: const Icon(Icons.cake),
              title: const Text('Predecir Edad'),
              selected: _selectedDrawerIndex == 2,
              onTap: () => _onSelectItem(2),
            ),
            ListTile(
              leading: const Icon(Icons.school),
              title: const Text('Universidades'),
              selected: _selectedDrawerIndex == 3,
              onTap: () => _onSelectItem(3),
            ),
            ListTile(
              leading: const Icon(Icons.cloud),
              title: const Text('Clima en RD'),
              selected: _selectedDrawerIndex == 4,
              onTap: () => _onSelectItem(4),
            ),
            ListTile(
              leading: const Icon(Icons.catching_pokemon),
              title: const Text('Pokémon'),
              selected: _selectedDrawerIndex == 5,
              onTap: () => _onSelectItem(5),
            ),
            ListTile(
              leading: const Icon(Icons.rss_feed),
              title: const Text('WordPress'),
              selected: _selectedDrawerIndex == 6,
              onTap: () => _onSelectItem(6),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Acerca de'),
              selected: _selectedDrawerIndex == 7,
              onTap: () => _onSelectItem(7),
            ),
          ],
        ),
      ),
      body: _screens[_selectedDrawerIndex], // Muestra la pantalla seleccionada
    );
  }
}