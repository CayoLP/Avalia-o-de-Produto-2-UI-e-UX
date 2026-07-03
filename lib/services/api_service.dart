import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/receita.dart';

class ApiService {
  final String urlBase = 'https://www.themealdb.com/api/json/v1/1';

  Future<List<Receita>> buscarReceitas(String termo) async {
    final busca = termo.trim().isEmpty ? 'chicken' : termo.trim();
    final url = Uri.parse('$urlBase/search.php?s=$busca');
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Erro ao carregar receitas');
    }

    final json = jsonDecode(response.body);
    final meals = json['meals'];

    if (meals == null) {
      return buscarPorIngrediente(busca);
    }

    return List<Map<String, dynamic>>.from(meals).map(Receita.fromMealDb).toList();
  }

  Future<List<Receita>> buscarPorIngrediente(String ingrediente) async {
    final url = Uri.parse('$urlBase/filter.php?i=' + ingrediente.trim());
    final response = await http.get(url);

    if (response.statusCode != 200) {
      return [];
    }

    final json = jsonDecode(response.body);
    final meals = json['meals'];

    if (meals == null) {
      return [];
    }

    final receitas = <Receita>[];
    final itens = List<Map<String, dynamic>>.from(meals).take(6);

    for (final item in itens) {
      final detalhe = await buscarDetalhe(item['idMeal'].toString());
      if (detalhe != null) {
        receitas.add(detalhe);
      }
    }

    return receitas;
  }

  Future<Receita?> buscarDetalhe(String id) async {
    final url = Uri.parse('$urlBase/lookup.php?i=$id');
    final response = await http.get(url);

    if (response.statusCode != 200) {
      return null;
    }

    final json = jsonDecode(response.body);
    final meals = json['meals'];

    if (meals == null) {
      return null;
    }

    return Receita.fromMealDb(Map<String, dynamic>.from(meals.first));
  }
}
