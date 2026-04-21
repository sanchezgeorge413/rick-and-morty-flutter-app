import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String url = "https://rickandmortyapi.com/api/character";

  Future<List<dynamic>> obtenerPersonajes() async {
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      Map<String, dynamic> data = jsonDecode(response.body);
      return data['results'];
    } else {
      throw Exception("Error de conexión");
    }
  }
}