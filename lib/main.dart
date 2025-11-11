import 'package:flutter/material.dart';
import 'splash.dart';

void main(){
  runApp( MyApp());
}
class MyApp extends StatelessWidget{
    const MyApp({ super.key});

     @override
  Widget build(BuildContext context){
       return MaterialApp(
        title: 'MyMediCheck',
         theme: ThemeData(
           colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
           useMaterial3: true,
           fontFamily: 'Roboto',
         ),
         debugShowCheckedModeBanner: false,
         home: const SplashPage(),
       );
     }
}