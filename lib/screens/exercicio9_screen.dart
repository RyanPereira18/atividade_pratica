import 'package:flutter/material.dart';

class Exercicio9Screen extends StatelessWidget {
  const Exercicio9Screen({super.key});

  @override
  Widget build(BuildContext context) {
    const imageUrl = 'https://raw.githubusercontent.com/polimorfismo/assets-curso-flutter-e-dart/main/imagens/rubi-icon.png';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Meu Primeiro App'),
        backgroundColor: Colors.grey[800],
        foregroundColor: Colors.white,
      ),
      body: Container(
        color: Colors.blueGrey[400],
        child: Center(
          child: Image.network(
            imageUrl,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return const CircularProgressIndicator();
            },
            errorBuilder: (context, error, stackTrace) {
              return const Text('Não foi possível carregar a imagem.');
            },
          ),
        ),
      ),
    );
  }
}