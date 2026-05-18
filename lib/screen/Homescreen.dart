import 'package:flutter/material.dart';
import 'package:note_handler_app/screen/Addscreen.dart';
import 'package:note_handler_app/screen/Updatescreen.dart';
import 'package:note_handler_app/services/ApiServices.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:note_handler_app/Note.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  late Future<List<Note>> _futureNotes;
  final Apiservices _apiservices = Apiservices();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _futureNotes = _apiservices.fetchNotes();
  }

  void _deleteNote(String id) async{
    await _apiservices.deleteNote(id);
    setState(() {
      _futureNotes = _apiservices.fetchNotes();      
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('List Notes')),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          Navigator.push(context,MaterialPageRoute(builder: (context) => const Addscreen()));   //navigate to Add Note screen       
        },
        child: const Icon(Icons.add),
      ),
      body: Container(             //add background image
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/Background.jpeg'),
            fit: BoxFit.cover
          )
        ),
        child: SafeArea(
          child: FutureBuilder(
            future: _futureNotes,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {   
                return const Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Center(child: Text('Empty Notes'));
              }
              final notes = snapshot.data!;
              return ListView.builder( 
                itemCount: notes.length,
                itemBuilder: (context,index){
                  final note = notes[index];
                  return Padding(
                    padding: const EdgeInsets.only(top: 20.0,right: 20.0,left: 20.0),  //add apppading
                    child: Expanded(                     
                      child: Container(          //add note into a container             
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20.0),
                          color: Colors.white
                        ),
                        child: ListTile(                         
                          title: Text(note.title),
                          titleTextStyle: GoogleFonts.imprima(fontSize: 22.0,color: Colors.black,fontWeight: FontWeight.bold),
                          subtitle: Text(note.content),
                          subtitleTextStyle: GoogleFonts.roboto(fontSize: 16.0,color: Colors.black),
                          trailing: IconButton(
                            onPressed: () => _deleteNote(note.id),  //delete note
                            icon: const Icon(Icons.delete)
                          ),
                          onTap: (){
                            Navigator.of(context).push(MaterialPageRoute(builder: (context) => Updatescreen(note : note)));  //navigate to Update Note screen
                          }                                                    
                        ),
                      ),
                    ),
                  );
                }
              );
            }           
          ),
        ),
      ),
    );
  }
}
