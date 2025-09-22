import 'package:flutter/material.dart';

class Exercicio2Screen extends StatelessWidget {
  const Exercicio2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exercício 2')),
      body: Center(
        child: Container(
          width: 300,
          height: 300,
          color: Colors.black,
          alignment: AlignmentDirectional.center,
          child: Container(
            width: 150,
            height: 150,
            color: Colors.red,
            alignment: AlignmentDirectional.center,
            child: Container(
              width: 75,
              height: 75,
              color: Colors.blue,
              alignment: AlignmentDirectional.center,
              child: Container(
                width: 37,
                height: 37,
                color: Colors.yellow,
              ),
            ),
          ),
        ),
      ),
    );
  }
}