import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/event.dart';
import '../models/question.dart';
import '../services/events_service.dart';
import '../services/questions_service.dart';

class EventDetailScreen extends StatefulWidget {
  final Event event;
  const EventDetailScreen({super.key, required this.event});

  @override
  State<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends State<EventDetailScreen> {
  final _questionsService = QuestionsService();
  final _eventsService = EventsService();
  final _questionController = TextEditingController();

  List<Question> _questions = [];
  bool _isLoadingQuestions = false;
  bool _isAnonymous = false;

  @override
  void initState() {
    super.initState();
    _loadQuestions();
  }

  Future<void> _loadQuestions() async {
    setState(() => _isLoadingQuestions = true);
    try {
      _questions = await _questionsService.fetchByEvent(widget.event.id);
    } catch (_) {}
    setState(() => _isLoadingQuestions = false);
  }

  Future<void> _submitQuestion() async {
    final text = _questionController.text.trim();
    if (text.isEmpty) return;

    try {
      await _questionsService.create(
        eventId: widget.event.id,
        userId: 'user-temp-001',
        userName: 'Participante',
        text: text,
        isAnonymous: _isAnonymous,
      );
      _questionController.clear();
      await _loadQuestions();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Pergunta enviada!')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro: $e')),
        );
      }
    }
  }

  Future<void> _doCheckin() async {
    try {
      await _eventsService.checkin(
        userId: 'user-temp-001',
        userName: 'Participante',
        eventId: widget.event.id,
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Check-in realizado com sucesso! ✅'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$e'), backgroundColor: Colors.orange),
        );
      }
    }
  }

  @override
  void dispose() {
    _questionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final event = widget.event;
    final dateFormat = DateFormat('dd/MM/yyyy • HH:mm');

    return Scaffold(
      appBar: AppBar(title: Text(event.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Informações do evento
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Chip(label: Text(event.category)),
                    const SizedBox(height: 12),
                    Text(
                      event.title,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.person, size: 18),
                        const SizedBox(width: 6),
                        Text(event.speaker),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.access_time, size: 18),
                        const SizedBox(width: 6),
                        Text(
                          '${dateFormat.format(event.startTime)} — ${DateFormat('HH:mm').format(event.endTime)}',
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.location_on, size: 18),
                        const SizedBox(width: 6),
                        Expanded(child: Text(event.location)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(event.description),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Botão de Check-in
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _doCheckin,
                icon: const Icon(Icons.qr_code_scanner),
                label: const Text('Fazer Check-in'),
              ),
            ),

            const SizedBox(height: 24),

            // Seção de perguntas
            Text(
              'Perguntas',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),

            // Campo de envio
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    TextField(
                      controller: _questionController,
                      decoration: const InputDecoration(
                        hintText: 'Escreva sua pergunta...',
                        border: OutlineInputBorder(),
                      ),
                      maxLines: 2,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Checkbox(
                          value: _isAnonymous,
                          onChanged: (v) =>
                              setState(() => _isAnonymous = v ?? false),
                        ),
                        const Text('Anônimo'),
                        const Spacer(),
                        FilledButton(
                          onPressed: _submitQuestion,
                          child: const Text('Enviar'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Lista de perguntas
            if (_isLoadingQuestions)
              const Center(child: CircularProgressIndicator())
            else if (_questions.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('Nenhuma pergunta ainda. Seja o primeiro!'),
                ),
              )
            else
              ..._questions.map((q) => Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      title: Text(q.text),
                      subtitle: Text(
                        q.isAnonymous ? 'Anônimo' : q.userName,
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('${q.votes}'),
                          IconButton(
                            icon: const Icon(Icons.thumb_up_outlined),
                            onPressed: () async {
                              await _questionsService.upvote(q.id);
                              _loadQuestions();
                            },
                          ),
                        ],
                      ),
                    ),
                  )),
          ],
        ),
      ),
    );
  }
}
