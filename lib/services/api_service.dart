import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // IP de ton PC (trouvée avec ipconfig) + port 5000
  static const String baseUrl = "http://192.168.100.112:3000/api/auth";

  static Future<Map<String, dynamic>> register(
      String name, String email, String password) async {
    try {
      print('📤 Envoi requête register à: $baseUrl/register');
      print('📦 Données: {name: $name, email: $email}');
      
      final response = await http.post(
        Uri.parse("$baseUrl/register"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "name": name,
          "email": email,
          "password": password
        }),
      ).timeout(const Duration(seconds: 30));

      print('📥 Statut: ${response.statusCode}');
      print('📥 Réponse: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body);
      } else {
        return {
          'success': false,
          'message': 'Erreur ${response.statusCode}: ${response.body}'
        };
      }
    } catch (e) {
      print('❌ Erreur de connexion: $e');
      return {
        'success': false,
        'message': 'Impossible de se connecter au serveur. Vérifie que:\n' +
                   '1. Le backend tourne (npm run dev)\n' +
                   '2. Téléphone et PC sur même WiFi\n' +
                   '3. IP ${baseUrl.split(':')[0]} est correcte'
      };
    }
  }

  static Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      print('📤 Envoi requête login à: $baseUrl/login');
      
      final response = await http.post(
        Uri.parse("$baseUrl/login"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "email": email,
          "password": password
        }),
      ).timeout(const Duration(seconds: 10));

      print('📥 Statut: ${response.statusCode}');
      print('📥 Réponse: ${response.body}');

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return {
          'success': false,
          'message': 'Erreur ${response.statusCode}: ${response.body}'
        };
      }
    } catch (e) {
      print('❌ Erreur de connexion: $e');
      return {
        'success': false,
        'message': 'Impossible de se connecter au serveur'
      };
    }
  }
}