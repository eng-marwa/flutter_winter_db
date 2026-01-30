import 'package:flutter/material.dart';
import 'package:flutter_winter_db/db/crud.dart';
import 'package:flutter_winter_db/widgets/note_form.dart';
import 'package:flutter_winter_db/widgets/notes_view.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  void initState() {
    Crud.instance.selectAllNotes();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(children: [NoteForm(),SizedBox(height: 30,) ,NotesView()]),
          ),
        ),
      ),
    );
  }
}
