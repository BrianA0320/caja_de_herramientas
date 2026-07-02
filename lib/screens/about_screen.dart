import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Card(
              elevation: 5,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: const EdgeInsets.all(30.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Círculo para tu foto de perfil local
                    Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        CircleAvatar(
                          radius: 70,
                          backgroundColor: Colors.indigo.shade100,
                          backgroundImage: const AssetImage('assets/mi_foto.png'),
                        ),
                        const CircleAvatar(
                          radius: 18,
                          backgroundColor: Colors.green,
                          child: Icon(Icons.check, color: Colors.white, size: 18),
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),
                    
                    // Tu nombre completo (Corregido con TextAlign.center)
                    const Text(
                      'Brian Ariel Santiago Martínez',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.indigo),
                    ),
                    const SizedBox(height: 5),
                    
                    // Tu rol / Ocupación
                    Text(
                      'Estudiante de Desarrollo de Software',
                      style: TextStyle(fontSize: 16, color: Colors.grey.shade600, fontWeight: FontWeight.w500),
                    ),
                    const Divider(height: 40, thickness: 1),
                    
                    // Datos de contacto en formato de lista limpia
                    const ListTile(
                      leading: Icon(Icons.school, color: Colors.indigo),
                      title: Text('Institución'),
                      subtitle: Text('ITLA (Instituto Tecnológico de las Américas)'),
                    ),
                    const ListTile(
                      leading: Icon(Icons.email, color: Colors.indigo),
                      title: Text('Correo Electrónico'),
                      subtitle: Text('brayansantiago0311@gmail.com'), // <-- Cambia por tu correo real si quieres
                    ),
                    const ListTile(
                      leading: Icon(Icons.code, color: Colors.indigo),
                      title: Text('Metodología'),
                      subtitle: Text('Flutter & Dart Clean Architecture'),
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