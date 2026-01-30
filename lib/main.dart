import 'package:flutter/material.dart';
import 'package:flutter_winter_db/db/db_helper.dart';
import 'package:flutter_winter_db/my_app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  DbHelper.instance.getDbInstance();
  runApp(const MyApp());
}
