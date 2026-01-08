import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:firebase_auth/firebase_auth.dart';

class ApiService {
  static const String baseUrl =
      'https://api-qqlr7z6poq-uc.a.run.app'; // URL REAL de Cloud Function

  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// ===============================
  /// HEADERS CON TOKEN (FORZADO)
  /// ===============================
  Future<Map<String, String>> _headers() async {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception('Usuario no autenticado (FirebaseAuth.currentUser == null)');
    }

    // 🔥 FORZAR REFRESH DEL TOKEN
    final token = await user.getIdToken(true);

    return {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  /// ===============================
  /// CREATE TICKET
  /// ===============================
  Future<Map<String, dynamic>> createTicket(
      Map<String, dynamic> payload) async {
    final response = await http.post(
      Uri.parse('$baseUrl/tickets'),
      headers: await _headers(),
      body: jsonEncode(payload),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode != 201) {
      throw Exception(data['message'] ?? 'Error creando ticket');
    }

    return data;
  }

  /// ===============================
  /// GET TICKETS
  /// ===============================
  Future<List<dynamic>> getTickets() async {
    final response = await http.get(
      Uri.parse('$baseUrl/tickets'),
      headers: await _headers(),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode != 200) {
      throw Exception(data['message'] ?? 'Error obteniendo tickets');
    }

    return data['data']['tickets'];
  }
}
