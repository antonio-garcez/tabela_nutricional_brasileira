import 'package:tabela_nutricional_brasileira/util/database_helper.dart';

class AlimentoRepository {
  final dbHelper = DatabaseHelper();

  Future<List<Map<String, dynamic>>> listarAlimentos() async {
    final db = await dbHelper.database;

    return await db.query(
      'alimentos',
      columns: ['codigo', 'nome', 'grupo'],
      limit: 20, // importante pra performance
    );
  }
}
