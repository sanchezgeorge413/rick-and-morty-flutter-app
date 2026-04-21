import 'package:flutter/material.dart';
import '../api_service.dart'; // CORREGIDO: ../ sale de la carpeta 'pages' para buscar el servicio
import 'detalle_page.dart';    // CORRECTO: Está en la misma carpeta

class PersonajesPage extends StatefulWidget {
  const PersonajesPage({super.key});

  @override
  State<PersonajesPage> createState() => _PersonajesPageState();
}

class _PersonajesPageState extends State<PersonajesPage> {
  final ApiService apiService = ApiService();
  List<dynamic> todosLosPersonajes = [];
  List<dynamic> personajesFiltrados = [];
  bool cargando = true;

  @override
  void initState() {
    super.initState();
    cargarDatos();
  }

  void cargarDatos() async {
    try {
      final datos = await apiService.obtenerPersonajes();
      setState(() {
        todosLosPersonajes = datos;
        personajesFiltrados = datos;
        cargando = false;
      });
    } catch (e) {
      setState(() => cargando = false);
    }
  }

  void filtrarBusqueda(String consulta) {
    setState(() {
      personajesFiltrados = todosLosPersonajes
          .where((p) => p['name'].toString().toLowerCase().contains(consulta.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rick & Morty Explorer'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              onChanged: (value) => filtrarBusqueda(value),
              decoration: InputDecoration(
                hintText: 'Buscar personaje...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(25)),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
          ),
        ),
      ),
      body: cargando 
        ? const Center(child: CircularProgressIndicator())
        : ListView.builder(
            itemCount: personajesFiltrados.length,
            itemBuilder: (context, index) {
              final personaje = personajesFiltrados[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  leading: Hero(
                    tag: personaje['id'],
                    child: CircleAvatar(backgroundImage: NetworkImage(personaje['image'])),
                  ),
                  title: Text(personaje['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(personaje['species']),
                  onTap: () => Navigator.push(
                    context, 
                    MaterialPageRoute(builder: (context) => DetallePersonaje(personaje: personaje))
                  ),
                ),
              );
            },
          ),
    );
  }
}