
import 'package:app_dbe6/config/routeur.dart';
import 'package:app_dbe6/core/service/api_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class PageAccueil extends StatefulWidget {
  const PageAccueil({super.key});

  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {
  final List<Map<String, dynamic>> _utilisateurs = [];
  //erreur peut être null, d'où le ? sur le type String
  String? erreur;
  bool estChargement = false;
  bool estEnCoursDeSuppression = false;

  //initState est appelé une seule fois, au moment de la création du widget, avant le build
  void initState() {
    super.initState();
    _chargerUtilisateurs();
  }

  Future<void> _chargerUtilisateurs() async {
    estChargement = true;
    erreur = null;
    setState(() {});
    try {
      final resultatRecu = await ApiService.fetchAllUsers();
      print("Resultat reçu: $resultatRecu");

      _utilisateurs.clear(); //vide la liste avant de la remplir à nouveau
      _utilisateurs.addAll(
        resultatRecu,
      ); //ajoute tous les éléments du résultat à la liste des utilisateurs
    } catch (e) {
      print('Erreur lors du chargement des utilisateurs: $e');
      erreur = e.toString();
    } finally {
      //finally est exécuté que l'opération réussisse ou échoue,
      estChargement = false;
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Acceuil")),
      body: estChargement
          ? Center(child: CircularProgressIndicator())
          : erreur != null
          ? Center(
              child: Text(
                "Erreur: $erreur",
                style: TextStyle(color: Colors.red, fontSize: 25),
              ),
            )
          : RefreshIndicator(
            onRefresh: _chargerUtilisateurs,
            child: ListView.builder(
              //physics: const AlwaysScrollableScrollPhysics(),//
              physics: const AlwaysScrollableScrollPhysics(),
                itemBuilder: (context, i) {
                  return Card(
                    child:Slidable(
  // Specify a key if the Slidable is dismissible.
  key: ValueKey("${_utilisateurs[i]['id']}"),

  // The start action pane is the one at the left or the top side.
  endActionPane: ActionPane(
    // A motion is a widget used to control how the pane animates.
    motion: const ScrollMotion(),

    // A pane can dismiss the Slidable.
    dismissible: DismissiblePane(onDismissed: () {}),

    // All actions are defined in the children parameter.
    children:[
      // A SlidableAction can have an icon and/or a label.
      SlidableAction(
        onPressed: (contex){
          // action de supresssion
           print("voulez vous suprimez");
           showDialog(context: context, builder:(context) => AlertDialog(
            title: Text("supression"),
            content: Text("Etes-vous sur de suprimer ${_utilisateurs[i]['fullName']}?"),
            actions: [
              ElevatedButton(onPressed: (){
                Navigator.pop(  context);
              },
               child: Text("annuler")),


               ElevatedButton(onPressed: estEnCoursDeSuppression 
               ? null
               :() async{
                estEnCoursDeSuppression  = true;
                setState(() {});
               final idASuprimer = _utilisateurs[i]["id"];
               try{
                final result = await ApiService.deleteUser("$idASuprimer");
               if(result==1){
                _chargerUtilisateurs();
                
               }if(context.mounted){
                Navigator.pop(context);
               }
               }
               catch(e){
                erreur = e.toString();
               }
               finally{
                if(context.mounted){
                  Navigator.pop(context);
                }
                estEnCoursDeSuppression  = false;
                setState(() { });
                  
               
               }
               },
               style: ElevatedButton.styleFrom(
                backgroundColor:estEnCoursDeSuppression  
                ?Colors.grey
                :Color(0xFFFE4A49),
                foregroundColor: Colors.white), 
               child: estEnCoursDeSuppression 
               ?CircularProgressIndicator()
               :Text("Confirmer"),
               )
            ],
           ));

        },
        backgroundColor: Color(0xFFFE4A49),
        foregroundColor: Colors.white,
        icon: Icons.delete,
        label: 'suprimer',
      ),
      SlidableAction(
        onPressed: (context){
          //action de modication
          print("voulez vous modifiez");
          showModalBottomSheet(context: context,
           builder: (context)=> Container(
            width: double.infinity,
            margin: EdgeInsets.all(10),
            child: Column(
              children: [
                Container(height: 10,
                width: 40,
                decoration:BoxDecoration(
                  color:Colors.blueGrey,
                  borderRadius:BorderRadius.circular(10),
                )
                ),
                SizedBox(height: 60),
              ],
            ),
           ));
        },
        backgroundColor: Color(0xFF21B7CA),
        foregroundColor: Colors.white,
        icon: Icons.edit_square,
        label: 'Modifier',
      ),
    ],
  ),
  // The child of the Slidable is what the user sees when the
  // component is not dragged.
  child: ListTile(
                      onTap: (){
                        final donneeUser = _utilisateurs[i];
                        Navigator.pushNamed(
                          context,
                          Routeur.pageProfil, 
                          arguments: donneeUser);
                      },
                      leading: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color.fromARGB(255, 221, 149, 142),
                            width: 2,
                          ),
                        ),
                        child: Hero(
                          tag: "${_utilisateurs[i]['id'] }",
                          child: CircleAvatar(
                            radius: 50,
                            backgroundImage: NetworkImage(
                              "http://i.pravatar.cc/150?u=${_utilisateurs[i]['id']}",
                            ),
                          ),
                        ),
                      ),
                      title: Text("${_utilisateurs[i]['fullName']}"),
                      subtitle: Text("${_utilisateurs[i]['email']}"),
                    ),
), 
                  );
                },
                //recupéer la taille du tableau
                itemCount: _utilisateurs.length,
              ),
          ),
    );
  }
}