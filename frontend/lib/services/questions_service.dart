import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';
import '../models/question.dart';

class QuestionsService {
  Future<List<Question>> fetchByEvent(String eventId) async {
    final response =
        await http.get(Uri.parse('$apiBaseUrl/questions/event/$eventId'));
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((e) => Question.fromJson(e)).toList();
    }
    throw Exception('Falha ao carregar perguntas');
  }

  Future<void> create({
    required String eventId,
    required String userId,
    required String userName,
    required String text,
    bool isAnonymous = false,
  }) async {
    final response = await http.post(
      Uri.parse('$apiBaseUrl/questions'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'eventId': eventId,
        'userId': userId,
        'userName': userName,
        'text': text,
        'isAnonymous': isAnonymous,
      }),
    );
    if (response.statusCode != 201) {
      throw Exception('Erro ao enviar pergunta');
    }
  }

  Future<void> upvote(String questionId) async {
    final response = await http.patch(
      Uri.parse('$apiBaseUrl/questions/$questionId/upvote'),
    );
    if (response.statusCode != 200) {
      throw Exception('Erro ao votar na pergunta');
    }
  }
}
