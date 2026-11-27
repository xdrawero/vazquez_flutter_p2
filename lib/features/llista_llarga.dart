import 'package:flutter/material.dart';
import 'usuaris.dart';

class LlistaLlarga extends StatelessWidget {
  const LlistaLlarga({super.key});
  
   @override
  Widget build(BuildContext context) {
    // Simulem una llista de 100 elements
    final List<Usuari> opcions = List.generate(llistaUsuaris.length,(index) => llistaUsuaris[index]);
    return Scaffold(
        appBar: AppBar(
          title: const Text('Llista d\'usuaris'),
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        ),
        body: ListView.builder(
          itemCount: opcions.length, // Especifica el nombre total d'elements
          itemBuilder: (BuildContext context, int index) {
            // Aquest mètode només es crida quan l'element és visible a la pantalla
            return ListTile(
              leading: CircleAvatar(
                child: Text('${index + 1}'),
              ),
              title: Text(getNom(index)),
              subtitle: Text(getEmail(index)),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // Acció en fer clic a un element
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('S\'ha seleccionat: ${getNom(index)}')),
              );
            },
          );
        },
      ),
    );
  }
}