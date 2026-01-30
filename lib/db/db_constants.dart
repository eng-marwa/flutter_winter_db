class DbConstants {
  DbConstants._();

  static const String dbName = 'notes.db';
  static const int dbVersion = 5;

  static const String tableName = 'notes';
  static const String colId = 'id';
  static const String colTitle = 'note_title';
  static const String colText = 'note_text';
  static const String colDate = 'createdAt';
  static const String colColor = 'color';
  static const String colUpdatedDate = 'updatedAt';
}
