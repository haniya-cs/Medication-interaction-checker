import 'package:flutter/material.dart';
import 'dart:async';
import 'interactionchecker.dart';
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashpageState();
}

class _SplashpageState extends State<SplashPage>{
@override

 void initState(){
     super.initState();
     Timer(const Duration(seconds: 3),(){
       Navigator.pushReplacement(context,
           MaterialPageRoute(builder: (context)=>const InteractionChecker(),)
       );
     });
  }

 @override
 Widget build(BuildContext context){
   return Scaffold(
      body: Stack(
        fit: StackFit.expand,children: [
          Image.asset('image.jpg',fit: BoxFit.cover),
        Container(color: Colors.teal.withValues(alpha: 0.6)),

        Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.medical_services_rounded, size: 110, color: Colors.white),
              SizedBox(height: 20),
              Text(
                'MyMediCheck',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 38,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Medication Interaction Checker',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                  fontStyle: FontStyle.italic,
                ),
              ),
              SizedBox(height: 40),
              CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            ],
          ),
        ),
        ],
      ),
   );

 }

}


