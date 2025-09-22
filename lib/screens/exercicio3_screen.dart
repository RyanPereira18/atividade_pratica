import 'package:flutter/material.dart';

class Exercicio3Screen extends StatelessWidget {
  const Exercicio3Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exercício 3')),
      body: Center(
        child: Container(
          alignment: Alignment.center,
          width: 200,
          height: 200,
          margin: const EdgeInsets.all(100),
          decoration: BoxDecoration(
            color: Colors.purple,
            border: Border.all(color: Colors.green, width: 3),
          ),
          child: const Text('Olá', style: TextStyle(fontSize: 30, color: Colors.white)),
        ),
      ),
    );
  }
}