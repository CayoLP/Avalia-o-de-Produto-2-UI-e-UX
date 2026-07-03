import 'package:flutter/material.dart';

import '../models/receita.dart';
import '../services/storage_service.dart';
import '../widgets/receita_card.dart';
import 'detalhes_screen.dart';

class FavoritosScreen extends StatefulWidget {
  const FavoritosScreen({super.key});

  @override
  State<FavoritosScreen> createState() => _FavoritosScreenState();
}

class _FavoritosScreenState extends State<FavoritosScreen> {
  final StorageService storage = StorageService();

  List<Receita> favoritos = [];

  @override
  void initState() {
    super.initState();
    carregarFavoritos();
  }

  Future<void> carregarFavoritos() async {
    favoritos = await storage.obterFavoritos();
    setState(() {});
  }

  Future<void> excluir(Receita receita) async {
    await storage.removerFavorito(receita.id);
    await carregarFavoritos();
  }

  void abrirDetalhes(Receita receita) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetalhesScreen(receita: receita)),
    ).then((_) => carregarFavoritos());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favoritos')),
      body: favoritos.isEmpty
          ? const Center(child: Text('Nenhuma receita favoritada.'))
          : RefreshIndicator(
              onRefresh: carregarFavoritos,
              child: ListView.builder(
                itemCount: favoritos.length,
                itemBuilder: (context, index) {
                  final receita = favoritos[index];
                  return ReceitaCard(
                    receita: receita,
                    onTap: () => abrirDetalhes(receita),
                    onFavoritar: () => excluir(receita),
                  );
                },
              ),
            ),
    );
  }
}
