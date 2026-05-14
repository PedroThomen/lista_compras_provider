import 'package:flutter/material.dart';
import '../models/produto.dart';

class ListaProvider extends ChangeNotifier {
  final List<Produto> _produtos = [];

  List<Produto> get produtos => _produtos;

  int get totalItens => _produtos.length;

  void adicionarProduto(String nome) {
    if (nome.trim().isNotEmpty) {
      _produtos.add(Produto(nome));
      notifyListeners();
    }
  }

  void removerProduto(int index) {
    _produtos.removeAt(index);
    notifyListeners();
  }
}