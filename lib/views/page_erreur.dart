import 'package:flutter/material.dart';

class PageErreur extends StatefulWidget {
  const PageErreur({super.key,required this.message});
  final String message;

  @override
  State<PageErreur> createState() => _PageErreurState();
}

class _PageErreurState extends State<PageErreur> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Erreur")),
      body: Center(
        child: Text(
          widget.message,
          style: TextStyle(fontSize:30,color: Colors.red),
        )

      )
    );
  }
}