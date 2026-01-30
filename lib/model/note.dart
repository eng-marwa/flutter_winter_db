import 'package:flutter_winter_db/db/db_constants.dart';

class Note {
  final int? id;
  final String title;
  final String text;
  final String date;
  final String? color;
  final String? updatedDate;

  Note({
    this.id,
    required this.title,
    required this.text,
    required this.date,
    this.color,
    this.updatedDate,
  });

  Map<String, dynamic> toMap() => {
    DbConstants.colId: id,
    DbConstants.colTitle: title,
    DbConstants.colText: text,
    DbConstants.colDate: date,
    DbConstants.colColor: color,
    DbConstants.colUpdatedDate: updatedDate,
  };

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map[DbConstants.colId],
      title: map[DbConstants.colTitle],
      text: map[DbConstants.colText],
      date: map[DbConstants.colDate],
      color: map[DbConstants.colColor],
      updatedDate: map[DbConstants.colUpdatedDate],
    );
  }

  Note copyWith({String? title, String? text, String? updatedDate}) {
    return Note(
      id: id,
      title: title ?? this.title,
      text: text ?? this.text,
      date: date,
      color: color,
      updatedDate: updatedDate ?? this.updatedDate,
    );
  }
}
