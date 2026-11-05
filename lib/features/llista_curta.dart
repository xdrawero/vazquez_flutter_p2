import 'package:flutter/material.dart';

import 'usuaris.dart';

class LlistaCurta extends StatefulWidget{
 const LlistaCurta({super.key});

@override
State<LlistaCurta> createState() => _LlistaCurta();
}

class _LlistaCurta extends State<LlistaCurta>{
  List<Usuari> llistaUsuaris = [
  Usuari(nom: "user1", email: "user1@gmail.com"),
  Usuari(nom: "user2", email: "user2@gmail.com"),
  Usuari(nom: "user3", email: "user3@gmail.com")
  ];

  @override
  Widget build(BuildContext context){
    return Scaffold(
       appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Llista Curta'),
      ),
      body:
      ListView(
        padding: const EdgeInsets.all(16.0),
        children:  [
          ListTile(
            title: Text('Nom: ${llistaUsuaris[0].nom}',),
            subtitle: Text('Email: ${llistaUsuaris[0].email}',),
          )
        ],
      )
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
    )
  }
}
*/