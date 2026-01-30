import 'package:flutter/cupertino.dart';
import 'package:flutter_winter_db/db/db_constants.dart';
import 'package:flutter_winter_db/db/db_helper.dart';
import 'package:flutter_winter_db/model/note.dart';
import 'package:sqflite/sqflite.dart';

class Crud {
  Crud._();

  static final Crud instance = Crud._();
  ValueNotifier<List<Note>> notesNotifier = ValueNotifier([]);

  //insert new note
  Future<int> insertNote(Note note) async {
    Database db = await DbHelper.instance.getDbInstance();
    int row = await db.insert(
      DbConstants.tableName,
      note.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    selectAllNotes();
    return row;
  }

  //select all notes
  void selectAllNotes() async {
    Database db = await DbHelper.instance.getDbInstance();
    List<Map<String, dynamic>> results = await db.query(
      DbConstants.tableName,
      orderBy: '${DbConstants.colDate} desc',
    );
    notesNotifier.value = results.map((e) => Note.fromMap(e)).toList();
  }

  //update specific note
  Future<int> updateNote(Note note) async {
    Database db = await DbHelper.instance.getDbInstance();
    int row = await db.update(
      DbConstants.tableName,
      note.toMap(),
      where: '${DbConstants.colId}=?',
      whereArgs: [note.id],
    );
    selectAllNotes();
    return row;
  }

  //delete specific note
  Future<int> deleteNote(int id) async {
    Database db = await DbHelper.instance.getDbInstance();
    int row = await db.delete(
      DbConstants.tableName,
      where: '${DbConstants.colId}=?',
      whereArgs: [id],
    );
    selectAllNotes();
    return row;
  }
}
