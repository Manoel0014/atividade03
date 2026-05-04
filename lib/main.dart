import 'package:atividade03/lista_filmes.dart';
import 'package:flutter/material.dart';


void main() {
  runApp(
    MaterialApp(
      home: const ListaFilmes(),
      themeMode: ThemeMode.system,
      theme: ThemeData(
        useMaterial3: true, // Standard for modern Flutter apps
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 8, 218, 71),
          brightness: Brightness.light,
        ),
      ),
    
      
      ));
}


