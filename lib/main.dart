import 'package:flutter/material.dart';

import 'features/usuaris.dart';
import 'features/llista_curta.dart';
import 'features/llista_llarga.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter - Dart',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomePage(title: 'Continguts'),
    );
  }
} 
class HomePage extends StatefulWidget{
  const HomePage({super.key, required this.title});

  final String title;

  @override
  State<HomePage> createState() => _HomePageState();

}

class _HomePageState extends State<HomePage>{
@override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body:
      ListView(
        padding: const EdgeInsets.all(24),
        children: [
          ListTile(
            title: Text('Llista Curta', style: Theme.of(context).textTheme.headlineSmall,),
            shape: RoundedRectangleBorder(side: BorderSide(color: Theme.of(context).colorScheme.primary, width: 1), borderRadius: BorderRadius.circular(8),),
            onTap: () {Navigator.push(context, MaterialPageRoute(builder: (context) => const LlistaCurta()),);},
          ),
          Padding(padding: const EdgeInsets.all(8)),
          ListTile(
           title: Text('Llista Llarga', style: Theme.of(context).textTheme.headlineSmall,),
           shape: RoundedRectangleBorder(side: BorderSide(color: Theme.of(context).colorScheme.primary, width: 1), borderRadius: BorderRadius.circular(8),),
           onTap: () {Navigator.push(context, MaterialPageRoute(builder: (context) => const LlistaLlarga()),);},
          ),
          ],
          ),
    );
  }
}
/*
class TestWidget extends StatelessWidget {
  const TestWidget({super.key, required this.objecte1});
  //Atributs classe
  final Usuari objecte1;

  @override
  Widget build(BuildContext context) {
    //Un exemple amb ListTile. Cal tenir en compte que dins s'ha d'utilitzar la instància objecte1
    return ListTile(
            leading: Icon(Icons.favorite),
            title: Text('Nom: ${objecte1.nom}',),
            subtitle: Text('Descripció del segon element'),
    );
  }
}
*/