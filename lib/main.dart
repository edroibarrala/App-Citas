import 'package:flutter/material.dart';
import 'login.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App de Citas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Paleta de colores principal.
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4CAF50), // Un verde agradable como color base.
          brightness: Brightness.light,
          primary: const Color(0xFF4CAF50), // Verde principal.
          secondary: const Color(0xFF66BB6A), // Verde más claro.
          surface: Colors.white, // Blanco para superficies como tarjetas (cards).
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5), // Fondo de las pantallas.

        // Estilo para los AppBars.
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black, // Color del texto y los íconos.
          elevation: 1,
          shadowColor: Colors.black26,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
        ),

        // Estilo para los botones elevados.
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF4CAF50), // Fondo verde.
            foregroundColor: Colors.white, // Texto blanco.
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        // Estilo para los campos de texto.
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.grey[200],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFF4CAF50)),
          ),
          labelStyle: TextStyle(color: Colors.grey[700]),
        ),

        // Estilo para las tarjetas.
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          color: Colors.white,
        ),
      ),
      home: const LoginScreen(), // Inicia con la pantalla de login.
    );
  }
}