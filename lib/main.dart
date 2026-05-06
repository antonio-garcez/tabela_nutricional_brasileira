import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
// import 'package:tabela_nutricional_brasileira/telas/configuracoes.dart';
// import 'package:tabela_nutricional_brasileira/telas/detalhe_alimento.dart';
import 'package:tabela_nutricional_brasileira/telas/inicial.dart';
import 'package:tabela_nutricional_brasileira/telas/sobre.dart';

Future<void> main() async {
  await Hive.initFlutter();
  await Hive.openBox('configuracoes');
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: TelaInicial());
  }
}
