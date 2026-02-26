import 'package:flutter/material.dart';

class PageProfil extends StatefulWidget {
  const PageProfil({super.key,required this.userData});
  final Map<String,dynamic> userData;

  @override
  State<PageProfil> createState() => _PageProfilState();
}

class _PageProfilState extends State<PageProfil> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(title:Text("Profil de ${widget.userData['fullName']}")),
      body: Center(
        child:Column(
          children: [
            SizedBox(height: 20),
            Hero(
              tag:"${widget.userData['id']}",
              child: CircleAvatar(
                radius:80,
                backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=${widget.userData['id']}'),
              ),
            ),
            SizedBox(height: 20),
          Text(
            widget.userData['fullName'],
            style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),
          ),
          Text(
            widget.userData['email'],
            style: TextStyle(fontSize: 20),
          )
          ],
          

        ) ,
        ),
    );

  }
}