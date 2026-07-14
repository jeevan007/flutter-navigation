import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget{

  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Colors.amber.shade100,
      appBar: AppBar(
        title: Text("My profile"),
      ),
      body:Icon(Icons.account_circle, size: 100)
    );
  }
}