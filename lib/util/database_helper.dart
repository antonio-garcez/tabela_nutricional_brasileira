import 'dart:io';
import 'package:flutter/services.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'tnb.db');

    // verifica se já existe
    final exists = await databaseExists(path);

    if (!exists) {
      // cria diretório se não existir
      await Directory(dirname(path)).create(recursive: true);
      // carrega do asset
      ByteData data = await rootBundle.load('assets/alimentos.db');
      List<int> bytes = data.buffer.asUint8List();
      // grava no dispositivo
      await File(path).writeAsBytes(bytes, flush: true);
    }

    return await openDatabase(path);
  }
}
