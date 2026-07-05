import 'package:flutter/material.dart';
import 'app_shell.dart';
import 'app_state.dart';

void main() {
  runApp(const TaranCakersApp());
}

class TaranCakersApp extends StatelessWidget {
  const TaranCakersApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AppStateScope(
      notifier: AppState(),
      child: MaterialApp(
        title: 'Taran Cakers',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF8B5E3C)),
          scaffoldBackgroundColor: Colors.transparent,
          useMaterial3: true,
        ),
        home: const AppShell(),
      ),
    );
  }
}
