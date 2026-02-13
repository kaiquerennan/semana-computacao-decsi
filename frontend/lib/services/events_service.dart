import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';
import '../models/event.dart';

class EventsService {
  Future<List<Event>> fetchAll() async {
    final response = await http.get(Uri.parse('$apiBaseUrl/events'));
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((e) => Event.fromJson(e)).toList();
    }
    throw Exception('Falha ao carregar eventos');
  }

  Future<Event> fetchById(String id) async {
    final response = await http.get(Uri.parse('$apiBaseUrl/events/$id'));
    if (response.statusCode == 200) {
      return Event.fromJson(jsonDecode(response.body));
    }
    throw Exception('Evento não encontrado');
  }

  Future<void> checkin({
    required String userId,
    required String userName,
    required String eventId,
  }) async {
    final response = await http.post(
      Uri.parse('$apiBaseUrl/checkin'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'userId': userId,
        'userName': userName,
        'eventId': eventId,
      }),
    );
    if (response.statusCode != 201) {
      final body = jsonDecode(response.body);
      throw Exception(body['message'] ?? 'Erro ao fazer check-in');
    }
  }
}
