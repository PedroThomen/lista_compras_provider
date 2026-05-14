import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/lista_provider.dart';
class ResumoPage extends StatelessWidget {
  const ResumoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ListaProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resumo'),
      ),
      body: Center(
        child: Text(
          'Total de itens: ${provider.totalItens}',
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}