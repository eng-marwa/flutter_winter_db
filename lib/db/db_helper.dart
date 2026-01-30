import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_winter_db/db/db_constants.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper {
  DbHelper._();

  static final DbHelper instance = DbHelper._();

  Future<String> _getDbPath() async {
    String path = await getDatabasesPath();
    return join(path, DbConstants.dbName);
  }

  Future<Database> getDbInstance() async {
    String path = await _getDbPath();
    return await openDatabase(
      path,
      version: DbConstants.dbVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
      onDowngrade: _onDowngrade,
      onOpen: _onOpen,
      onConfigure: _onConfigure,
      readOnly: false,
      singleInstance: true,
    );
  }

  FutureOr<void> _onCreate(Database db, int version) {
    debugPrint('on create called');
    try {
      String sql =
          'create table ${DbConstants.tableName}( ${DbConstants.colId} integer primary key autoincrement, ${DbConstants.colTitle} text, ${DbConstants.colText} text, ${DbConstants.colDate} text)';
      db.execute(sql);
    } on DatabaseException catch (e) {
      debugPrint('error in creating table ${e.toString()}');
    }
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    debugPrint('on upgrade called');
    try {
      String sql =
          'alter table ${DbConstants.tableName} add column ${DbConstants.colColor} text';
      await db.execute(sql);
      String sql1 =
          'alter table ${DbConstants.tableName} add column ${DbConstants.colUpdatedDate} text';
      await db.execute(sql1);
    } on DatabaseException catch (e) {
      debugPrint('error in upgrading table ${e.toString()}');
    }
  }

  FutureOr<void> _onDowngrade(Database db, int oldVersion, int newVersion) {
    debugPrint('on downgrade called');
  }

  FutureOr<void> _onOpen(Database db) {
    debugPrint('on open called');
  }

  FutureOr<void> _onConfigure(Database db) {
    debugPrint('on configure called');
  }
}
