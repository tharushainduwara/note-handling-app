import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:note_handler_app/screen/Homescreen.dart';
import 'package:note_handler_app/utils/style.dart';

class Starterscreen extends StatefulWidget {
  const Starterscreen({super.key});

  @override
  State<Starterscreen> createState() => _StarterscreenState();
}

class _StarterscreenState extends State<Starterscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(            //add background image
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/Background.jpeg'),
            fit: BoxFit.cover
          )
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 250.0,),      //add spacebetween
              Textdecoration.main(),
              Textdecoration.main(text:'Note Handler',fonttype: GoogleFonts.righteous),
              const SizedBox(height: 10.0,),  //add spacebetween
              MaterialButton(              // add button to navigate into homescreen
                textColor: Colors.white,               
                color: Colors.red,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
                onPressed: (){
                  Navigator.push(context,MaterialPageRoute(builder: (context)=> const Homescreen()));
                },
                child: const Text('Start Here'),   // button text
              ),
              const SizedBox(height: 250.0,),
              Text('Begin your journey of handling notes',
                style: GoogleFonts.rhodiumLibre(
                  fontSize: 12.0,
                  color: Colors.white,  
                ),                      
              )
            ],
          ),
        ),
      ),
    );
  }
}