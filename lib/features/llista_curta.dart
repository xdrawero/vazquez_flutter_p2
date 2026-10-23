import 'package:flutter/material.dart';

class LlistaCurta extends StatefulWidget{
 const LlistaCurta({super.key});

@override
State<LlistaCurta> createState() => _LlistaCurta();
}

class _LlistaCurta extends State<LlistaCurta>{
  @override
  Widget build(BuildContext context){
    return Scaffold(
       appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Llista Curta'),
      ),
    );
  }
}