import 'package:flutter/material.dart';

class Exercicio7Screen extends StatefulWidget {
  const Exercicio7Screen({super.key});

  @override
  State<Exercicio7Screen> createState() => _Exercicio7ScreenState();
}

class _Exercicio7ScreenState extends State<Exercicio7Screen> {
  int _indiceSelecionado = 0;

  static const List<Widget> _telas = <Widget>[
    Center(
      child: Text.rich(
        TextSpan(
          children: <TextSpan>[
            TextSpan(text: 'Olá, ', style: TextStyle(color: Colors.blue)),
            TextSpan(text: 'Mundo!', style: TextStyle(color: Colors.red)),
          ],
          style: TextStyle(fontSize: 24),
        ),
      ),
    ),
    Center(child: Text('Você está na Tela 2', style: TextStyle(fontSize: 24))),
    Center(child: Text('Você está na Tela 3', style: TextStyle(fontSize: 24))),
  ];

  void _aoTocarNoItem(int index) {
    setState(() {
      _indiceSelecionado = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exercício 7')),
      body: _telas.elementAt(_indiceSelecionado),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Tela 1'),
          BottomNavigationBarItem(icon: Icon(Icons.apps), label: 'Tela 2'),
          BottomNavigationBarItem(icon: Icon(Icons.feed), label: 'Tela 3'),
        ],
        currentIndex: _indiceSelecionado,
        selectedItemColor: Colors.blue,
        onTap: _aoTocarNoItem,
      ),
    );
  }
}