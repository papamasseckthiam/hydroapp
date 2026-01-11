import 'package:flutter/material.dart';
import 'package:hydroapp/model/utilisateur.dart';
import 'package:hydroapp/services/authservices.dart';

class Compte extends StatefulWidget {
  const Compte({Key? key}) : super(key: key);

  @override
  _CompteState createState() => _CompteState();
}

class _CompteState extends State<Compte> {
  @override
  Widget build(BuildContext context) {
    TextEditingController Prenom = TextEditingController();
    TextEditingController Nom = TextEditingController();
    TextEditingController Email= TextEditingController();
    TextEditingController Motdepasse= TextEditingController();
    return Scaffold(
      appBar: AppBar(
        title: Text("Compte"),
        centerTitle: true,
      ),
      body: Container(
        child: Column(
          children: [
            Container(
              color: Colors.deepPurple,
              width: 200,
              margin: EdgeInsets.all(20),

              child: Center(
                child: Icon(
                  Icons.person,
                  size: 150,
                  color: Colors.white,
                ),
              ),
            ),
            Container(
              margin:EdgeInsets.all(20),
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(

                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.green,
                    spreadRadius: 1,                      // étalement
                    blurRadius: 5,                        // flou
                    offset: Offset(2, 2),                 // décalage x et y
                  ),
                ],
                gradient: LinearGradient(
                  colors: [
                    Colors.blue,
                    Colors.deepPurple,  // deuxième couleur pour le gradient
                  ],
                  begin: Alignment.topLeft,   // début du gradient
                  end: Alignment.bottomRight, // fin du gradient
                ),
              ),

              child: Column(

                children: [
                  TextField(
                    controller:Prenom,
                    decoration: const InputDecoration(
                      labelText: 'premon',
                      hintText: 'Entrer votre prenom',
                      border: OutlineInputBorder(

                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  TextField(
                    controller:Nom,
                    decoration: const InputDecoration(
                        labelText: 'Nom',
                        hintText: 'Entrer votre nom',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 20),
                  TextField(
                    controller:Email,
                    decoration: const InputDecoration(
                        labelText: 'email',
                        hintText: 'exemple@gmai.com',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 20),
                  TextField(
                    controller:Motdepasse,
                    obscureText: true,
                    decoration: const InputDecoration(
                        labelText: 'Mot de passe',
                        hintText: 'Mot de passe',
                      border: OutlineInputBorder(),
                    ),
                  ),

                ],
              ),
            ),
            Container(
              margin: EdgeInsets.all(20),
                child: Center(
                  child: ElevatedButton(
                    onPressed:() async{

                      Autservice auth=Autservice();
                      Utilisateur? user= await auth.crerUtilisateur(prenom:Prenom.text,nom:Nom.text,email:Email.text,motdepasse:Motdepasse.text);
                      if (user != null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Compte créé avec succès !"),
                            backgroundColor: Colors.green,
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Erreue de creation!"),
                            backgroundColor: Colors.green,
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                    child: Text(
                      "VALIDER",
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),

                  ),

                ),

                )

          ],
        ),
      )
    );
  }
}
