import 'package:flutter/material.dart';

void main() {
  runApp(MonApplication());
}

class Etudiant {
  final String nom;
  final double moyenne;

  // Constructeur etait defini ben dehors de la classe etudiant d'ou l'erreur
  Etudiant({required this.nom, required this.moyenne});
}

class MonApplication extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: PageAccueil(),
      routes: {
        '/details': (context) => DetailPage(),
      },
      // build incorrecte avec des accolades et des points-virgules mal placés après la déclaration des routes
    );
  }
}

class PageAccueil extends StatelessWidget {
  final List<Etudiant> etudiants = [
    // List contient un élément invalide 1 qui doit etre supprimer
    Etudiant(nom: 'Alice', moyenne: 17.25),
    Etudiant(nom: 'Bob', moyenne: 16.5),
    Etudiant(nom: 'Charlie', moyenne: 11.75),
    Etudiant(nom: 'David', moyenne: 12.75),
    Etudiant(nom: 'Eve', moyenne: 13.5),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Le title est mal placé. Il est défini après la fermeture de l'AppBar donc title à l'intérieur de l'AppBar
        title: Text('Liste des étudiants'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        // Les propriétés d'alignement doivent etre définies dans le Padding au lieu du Child:Column donc mainAxisAlignment et crossAxisAlignment dans la Column
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              'Liste des étudiants et de leurs moyennes :',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 16.0),
            Expanded(
              child: ListView.builder(
                itemCount: etudiants.length,
                itemBuilder: (context, index) {
                  final etudiant = etudiants[index];
                  return Container(
                    margin: EdgeInsets.only(bottom: 16.0),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: ListTile(
                      //La propriété subtitle et l'onTap sont définis après la fermeture du ListView.builder donc il faudrait les déplacer subtitle et onTap à l'intérieur de la définition du ListTile.
                      title: Text('Nom: ${etudiant.nom}'),
                      
                      subtitle: Text('Moyenne: ${etudiant.moyenne}'),
                      onTap: () {
                        
                        Navigator.pushNamed(
                          context,
                          '/details',
                          arguments: etudiant,
                        );
                      },
                      // Fermeture du ListTile
                    ),
                  );
                },
              ),
            ),
            
            // Bouton
            ElevatedButton(
              child: Text('Calculer la moyenne de la classe'),
              onPressed: () {
                // La déclaration de la fonction onPressed et le code de la moyenne sont fragmentés: Syntaxe d'affectation
                final average = calculateMoyenne(etudiants); 
                moyenneAlertDialog(context, average); // Afficher l'alerte
              },
            ),
          ],
        ),
      ),
    );
  }
}

double calculateMoyenne(List<Etudiant> etudiants) {
  //La fonction calculateMoyenne est fondamentalement erronée et
    // renverra un résultat incorrect ou causera une exception.
    //il faut donc supprimer la ligne var total = 0; à l'intérieur de la boucle et supprimer le cast as int.
    // La variable total n'etant plus redéfinie, et on ajoute un double
  double total = 0.0;
  for (var etudiant in etudiants) {
    
    total += etudiant.moyenne;
  }
  return total / etudiants.length;
}

//  Structure de l'AlertDialog
void moyenneAlertDialog(BuildContext context, double average) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('Moyenne des étudiants'),
        content: Text('La moyenne des étudiants est: ${average.toStringAsFixed(2)}'), // Ajout de .toStringAsFixed(2) pour un meilleur affichage
        actions: <Widget>[
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: Text('OK'), // Le child est à l'intérieur du TextButton
          ),
        ],
      );
    },
  );
}

class DetailPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final etudiant = ModalRoute.of(context)!.settings.arguments as Etudiant;
    return Scaffold(
      appBar: AppBar(
        title: Text('Détails de l\'étudiant'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              //  Échappement de l'apostrophe et interpolation
              'Nom de l\'étudiant: ${etudiant.nom}',
              style: TextStyle(fontSize: 18),
            ),
            Text(
              // Interpolation
              'Moyenne: ${etudiant.moyenne}',
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}