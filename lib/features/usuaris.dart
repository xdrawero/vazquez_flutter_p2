class Usuari {
  String nom;
  String email;

  Usuari({
    required this.nom, 
    required this.email
    });


}
  List<Usuari> llistaUsuaris = [
  Usuari(nom: "user1", email: "user1@gmail.com"),
  Usuari(nom: "user2", email: "user2@gmail.com"),
  Usuari(nom: "user3", email: "user3@gmail.com"),
  Usuari(nom: "user4", email: "user4@gmail.com")
  ];
String getNom(int i){
  return llistaUsuaris[i].nom;
}
String getEmail(int i){
  return llistaUsuaris[i].email;
}
