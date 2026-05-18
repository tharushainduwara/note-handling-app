import 'package:flutter/material.dart';
import 'Homescreen.dart';
import 'package:note_handler_app/Note.dart';
import 'package:note_handler_app/services/ApiServices.dart';

class Updatescreen extends StatefulWidget {
  final Note? note;
  const Updatescreen({super.key, this.note});

  @override
  State<Updatescreen> createState() => _UpdatescreenState();
}

class _UpdatescreenState extends State<Updatescreen> {
  //late Future<List<Note>> _futureNotes;
  final Apiservices _apiservices = Apiservices();

  final TextEditingController text1 = TextEditingController();
  final TextEditingController text2 = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if (widget.note != null) {
      text1.text = widget.note!.title;
      text2.text = widget.note!.content;
    }
  }

  void _updateNote(Note note) async {
    await _apiservices.updateNote(note.id, note);
    Navigator.of(context).push(MaterialPageRoute(builder: (context) => const Homescreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Update Note'),
      ),
      body: Container(               //add background image
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/Background.jpeg'),
            fit: BoxFit.cover)),
        child: SafeArea(
          child: Padding(
          padding: const EdgeInsets.all(20.0),     //add apppading
          child: ListView(     //make the screen scrollable
            children: [
              TextField(              //add text input field 1
                controller: text1,
                keyboardType: TextInputType.name,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  hintText: 'Title',
                  hintStyle: const TextStyle(fontWeight: FontWeight.w400),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
              ),
              const SizedBox(height: 20.0),           //add spacebetween
              TextField(              //add text input field 2
                maxLines: null,
                controller: text2,
                keyboardType: TextInputType.name,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  hintText: 'Start writing',
                  hintStyle: const TextStyle(fontWeight: FontWeight.w400),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
              ),
              const SizedBox(height: 20.0),          //add spacebetween
              Column(
                children: [
                  MaterialButton(              // adding a button to update note
                    textColor: Colors.white,
                    color: const Color(0xFF195AFF),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.0)),
                    onPressed: () {
                      _updateNote(Note(
                          id: widget.note!.id,
                          title: text1.text,
                          content: text2.text));
                    },
                    child: const Text('Update'),    //button text
                  ),
                ],
              )
            ],
          ),
        )),
      ),
    );
  }
}
