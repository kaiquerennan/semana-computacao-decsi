import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/events_provider.dart';
import '../providers/schedule_provider.dart';
import 'event_detail_screen.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ScheduleProvider>().loadSchedule();
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheduleProvider = context.watch<ScheduleProvider>();
    final eventsProvider = context.watch<EventsProvider>();
    final dateFormat = DateFormat('dd/MM • HH:mm');

    final scheduledEvents = eventsProvider.events
        .where((e) => scheduleProvider.isScheduled(e.id))
        .toList()
      ..sort((a, b) => a.startTime.compareTo(b.startTime));

    if (scheduleProvider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (scheduledEvents.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.calendar_today, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text('Sua agenda está vazia.'),
            SizedBox(height: 8),
            Text(
              'Adicione eventos na aba Programação!',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: scheduledEvents.length,
      itemBuilder: (context, index) {
        final event = scheduledEvents[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: CircleAvatar(
              child: Text(
                DateFormat('dd').format(event.startTime),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            title: Text(
              event.title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              '${dateFormat.format(event.startTime)} • ${event.location}',
            ),
            trailing: IconButton(
              icon: const Icon(Icons.bookmark_remove),
              onPressed: () => scheduleProvider.toggle(event.id),
              tooltip: 'Remover da agenda',
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EventDetailScreen(event: event),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
