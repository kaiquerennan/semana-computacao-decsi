import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';

class ScheduleService {
  Future<List<Map<String, dynamic>>> fetchByUser(String userId) async {
    final response =
        await http.get(Uri.parse('$apiBaseUrl/schedule/$userId'));
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.cast<Map<String, dynamic>>();
    }
    throw Exception('Falha ao carregar agenda');
  }

  Future<void> addToSchedule({
    required String userId,
    required String eventId,
  }) async {
    final response = await http.post(
      Uri.parse('$apiBaseUrl/schedule'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'userId': userId, 'eventId': eventId}),
    );
    if (response.statusCode != 201) {
      final body = jsonDecode(response.body);
      throw Exception(body['message'] ?? 'Erro ao adicionar à agenda');
    }
  }

  Future<void> removeFromSchedule({
    required String userId,
    required String eventId,
  }) async {
    final response = await http.delete(
      Uri.parse('$apiBaseUrl/schedule/$userId/$eventId'),
    );
    if (response.statusCode != 200) {
      throw Exception('Erro ao remover da agenda');
    }
  }
}
