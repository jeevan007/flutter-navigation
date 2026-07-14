import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget{

  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text("Settings"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.settings_outlined, size:10),
            TextButton(onPressed: (){
              Navigator.pop(context);
            }, child: Text("Go back"))
          ],
        )
      )
    );

  }
}