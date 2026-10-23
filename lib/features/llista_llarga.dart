import 'package:flutter/material.dart';

class LlistaLlarga extends StatefulWidget{
 const LlistaLlarga({super.key});

@override
State<LlistaLlarga> createState() => _LlistaLlarga();
}

class _LlistaLlarga extends State<LlistaLlarga>{
  @override
  Widget build(BuildContext context){
    return Scaffold(
       appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Llista Llarga'),
      ),
    );
  }
}