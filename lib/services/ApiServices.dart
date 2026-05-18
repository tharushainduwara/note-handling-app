import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:note_handler_app/Note.dart';

class Apiservices{
  static const String baseUrl = 'https://mad-course-rest-note-api.vercel.app/api/notes';     //fetching api data
  Future<List<Note>> fetchNotes() async{
    final rs = await http.get(Uri.parse(baseUrl));

    if(rs.statusCode == 200){
      List<dynamic> body = json.decode(rs.body);
      return body.map((dynamic item)=> Note.fromJson(item)).toList();
    }else{
      throw Exception('Failed to load notes');
    }
  }


  Future <Note> createNote(Note note) async{      //creating note
   final rs = await http.post(
    Uri.parse(baseUrl),
    body: json.encode(note.toJson()),
    headers: {
      'Content-Type': 'application/json'
    }
   ); 
   if(rs.statusCode == 201 || rs.statusCode == 200){
    return Note.fromJson(json.decode(rs.body));
   }else{
    throw Exception('Failed to load notes');
   }
  }
  
  Future <Note> updateNote(String id,Note note) async{    //updating note
    try{
      final rs = await http.put(
        Uri.parse('$baseUrl/$id'),
        body: json.encode(note.toJson()),
        headers: {
          'Content-Type': 'application/json'
        }
      );
      if(rs.statusCode == 200){
        return Note.fromJson(json.decode(rs.body));
      }else{
        throw Exception('Failed to load notes');
      }      
    }catch(e){
      throw Exception('$e');
    }        
    }

    Future <void> deleteNote(String id) async{       //deleting note
      try{
        final rs = await http.delete(
          Uri.parse('$baseUrl/$id'),
        );
        if(rs.statusCode != 200){
          throw Exception('Failed to load notes');
        }
      }catch(e){
         throw Exception('$e');
      }
    }
}