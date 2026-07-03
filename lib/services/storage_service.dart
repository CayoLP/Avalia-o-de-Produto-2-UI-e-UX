import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/receita.dart';

class StorageService {
  static const String chaveFavoritos = 'receitas_favoritas';
  static const String chaveCriadas = 'receitas_criadas';
  static const String chaveNome = 'nome_usuario';

  Future<void> salvarFavorito(Receita receita) async {
    final prefs = await SharedPreferences.getInstance();
    final favoritos = prefs.getStringList(chaveFavoritos) ?? [];
    final existe = favoritos.any((item) => Receita.fromJson(jsonDecode(item)).id == receita.id);

    if (!existe) {
      favoritos.add(jsonEncode(receita.toJson()));
      await prefs.setStringList(chaveFavoritos, favoritos);
    }
  }

  Future<List<Receita>> obterFavoritos() async {
    final prefs = await SharedPreferences.getInstance();
    final favoritos = prefs.getStringList(chaveFavoritos) ?? [];

    return favoritos.map((item) => Receita.fromJson(jsonDecode(item))).toList();
  }

  Future<void> removerFavorito(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final favoritos = prefs.getStringList(chaveFavoritos) ?? [];

    favoritos.removeWhere((item) => Receita.fromJson(jsonDecode(item)).id == id);
    await prefs.setStringList(chaveFavoritos, favoritos);
  }

  Future<void> salvarReceitaCriada(Receita receita) async {
    final prefs = await SharedPreferences.getInstance();
    final receitas = prefs.getStringList(chaveCriadas) ?? [];

    receitas.add(jsonEncode(receita.toJson()));
    await prefs.setStringList(chaveCriadas, receitas);
  }

  Future<List<Receita>> obterReceitasCriadas() async {
    final prefs = await SharedPreferences.getInstance();
    final receitas = prefs.getStringList(chaveCriadas) ?? [];

    return receitas.map((item) => Receita.fromJson(jsonDecode(item))).toList();
  }

  Future<void> salvarNome(String nome) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(chaveNome, nome);
  }

  Future<String> obterNome() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(chaveNome) ?? 'Visitante';
  }
}
