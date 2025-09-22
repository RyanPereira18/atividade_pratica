import 'package:flutter/material.dart';

class Exercicio1Screen extends StatelessWidget {
  const Exercicio1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exercício 1')),
      body: Center(
        child: Container(
          width: 310,
          height: 310,
          decoration: BoxDecoration(
            color: Colors.yellow,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.red, width: 4),
          ),
          child: const Center(
            child: Text('Olá Mundo!', style: TextStyle(fontSize: 24)),
          ),
        ),
      ),
    );
  }
}