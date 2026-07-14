import 'package:flutter/material.dart';
import 'package:flutter_pro/app_routes.dart';

void  main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  
  Widget build(BuildContext context){
    return MaterialApp(title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        initialRoute: AppRoutes.route_home,
        routes: AppRoutes.mRoutes,
    );
  }
}