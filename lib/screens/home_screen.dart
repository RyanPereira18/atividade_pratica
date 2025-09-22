// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:atividade_pratica/screens/exercicio1_screen.dart'; // Importe cada tela
import 'package:atividade_pratica/screens/exercicio2_screen.dart';
import 'package:atividade_pratica/screens/exercicio3_screen.dart';
import 'package:atividade_pratica/screens/exercicio4_screen.dart';
import 'package:atividade_pratica/screens/exercicio5_screen.dart';
import 'package:atividade_pratica/screens/exercicio6_screen.dart';
import 'package:atividade_pratica/screens/exercicio7_screen.dart';
import 'package:atividade_pratica/screens/exercicio8_screen.dart';
import 'package:atividade_pratica/screens/exercicio9_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hora de Praticar - Flutter'),
      ),
      body: ListView(
        children: <Widget>[
          _buildListItem(context, 'Exercício 1: Container com Texto', const Exercicio1Screen()),
          _buildListItem(context, 'Exercício 2: Quadrados Centralizados', const Exercicio2Screen()),
          _buildListItem(context, 'Exercício 3: Container com Margem', const Exercicio3Screen()),
          _buildListItem(context, 'Exercício 4: AppBar com Gradiente', const Exercicio4Screen()),
          _buildListItem(context, 'Exercício 5: Botão Customizado', const Exercicio5Screen()),
          _buildListItem(context, 'Exercício 6: Botão Central e FAB', const Exercicio6Screen()),
          _buildListItem(context, 'Exercício 7: Bottom Navigation', const Exercicio7Screen()),
          _buildListItem(context, 'Exercício 8: Clone UI (Drawer)', const Exercicio8Screen()),
          _buildListItem(context, 'Exercício 9: Imagem da Internet', const Exercicio9Screen()),
        ],
      ),
    );
  }

  Widget _buildListItem(BuildContext context, String title, Widget screen) {
    return ListTile(
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => screen),
        );
      },
    );
  }
}