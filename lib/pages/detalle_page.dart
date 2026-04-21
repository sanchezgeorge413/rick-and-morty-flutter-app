import 'package:flutter/material.dart';

class DetallePersonaje extends StatelessWidget {
  final dynamic personaje; // Recibe los datos del personaje seleccionado
  const DetallePersonaje({super.key, required this.personaje});

  // Función para poner el color según si está vivo o muerto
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
            // Foto grande con efecto Hero (la animación que se expande)
            Hero(
              tag: personaje['id'],
              child: Image.network(
                personaje['image'], 
                width: double.infinity, 
                height: 350, 
                fit: BoxFit.cover
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    personaje['name'], 
                    style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)
                  ),
                  const Divider(),
                  const SizedBox(height: 10),
                  
                  // Fila para el Estatus con el color dinámico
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