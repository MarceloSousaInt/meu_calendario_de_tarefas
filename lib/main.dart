import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'auth_screen.dart'; // Importa a tela de autenticação

void main() {
  // Inicializa a formatação de data para o local 'pt_BR' (Português do Brasil)
  initializeDateFormatting('pt_BR', null).then((_) {
    runApp(const MyApp());
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calendário de Tarefas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        // Azul principal
        primaryColor: const Color(0xFF1565C0),
        // Azul destaque para botões e elementos interativos
        hintColor: const Color(0xFF1E88E5),
        // Fundo suave em tom azulado
        scaffoldBackgroundColor: const Color(0xFFE3F2FD),
        // Estilo para os botões elevados (ElevatedButton)
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1565C0), // Azul forte
            foregroundColor: Colors.white, // Texto branco
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
        ),
        // Estilo para os campos de texto (InputDecoration)
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white.withOpacity(0.9),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: Color(0xFF1565C0), width: 2),
          ),
        ),
        // Tema para os cartões (Card)
        cardTheme: CardThemeData(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        ),
        // Estilo para o ícone do FloatingActionButton
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF1E88E5), // Azul intermediário
          foregroundColor: Colors.white,
        ),
      ),
      home: const AuthScreen(), // Tela inicial de autenticação
    );
  }
}
