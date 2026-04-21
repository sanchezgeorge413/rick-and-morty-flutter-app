import 'package:flutter/material.dart';
import 'api_service.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: const PersonajesPage(),
    );
  }
}

class PersonajesPage extends StatefulWidget {
  const PersonajesPage({super.key});

  @override
  State<PersonajesPage> createState() => _PersonajesPageState();
}

class _PersonajesPageState extends State<PersonajesPage> {
  final ApiService apiService = ApiService();
  
  // Listas para el buscador
  List<dynamic> todosLosPersonajes = [];
  List<dynamic> personajesFiltrados = [];
  bool cargando = true;

  @override
  void initState() {

    
    super.initState();
    cargarDatos();
  }

  // Función para bajar los datos una sola vez al inicio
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

  // Función que filtra la lista según lo que escribas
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
              onChanged: (value) => filtrarBusqueda(value), // Filtra al escribir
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

// Mantenemos la pantalla de detalle con los colores que hicimos antes
class DetallePersonaje extends StatelessWidget {
  final dynamic personaje;
  const DetallePersonaje({super.key, required this.personaje});

  Color obtenerColorEstatus(String status) {
    if (status == 'Alive') return Colors.green;
    if (status == 'Dead') return Colors.red;
    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(personaje['name'])),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Hero(
              tag: personaje['id'],
              child: Image.network(personaje['image'], width: double.infinity, height: 350, fit: BoxFit.cover),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(personaje['name'], style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                  const Divider(),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Text("Estatus: ", style: TextStyle(fontSize: 18)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: obtenerColorEstatus(personaje['status']).withOpacity(0.2),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(
                          personaje['status'],
                          style: TextStyle(
                            fontSize: 18, 
                            fontWeight: FontWeight.bold,
                            color: obtenerColorEstatus(personaje['status']),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text("Especie: ${personaje['species']}", style: const TextStyle(fontSize: 18)),
                  Text("Género: ${personaje['gender']}", style: const TextStyle(fontSize: 18)),
                  Text("Origen: ${personaje['origin']['name']}", style: const TextStyle(fontSize: 18)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}