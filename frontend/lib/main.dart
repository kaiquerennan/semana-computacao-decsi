import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/events_provider.dart';
import 'providers/schedule_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const SemanaComputacaoApp());
}

class SemanaComputacaoApp extends StatelessWidget {
  const SemanaComputacaoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => EventsProvider()),
        ChangeNotifierProvider(create: (_) => ScheduleProvider()),
      ],
      child: MaterialApp(
        title: 'Semana da Computação DECSI',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorSchemeSeed: const Color(0xFF1565C0),
          useMaterial3: true,
          brightness: Brightness.light,
        ),
        darkTheme: ThemeData(
          colorSchemeSeed: const Color(0xFF1565C0),
          useMaterial3: true,
          brightness: Brightness.dark,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
