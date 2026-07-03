import 'package:flutter/material.dart';

import '../models/receita.dart';
import '../services/storage_service.dart';
import '../widgets/info_item.dart';

class DetalhesScreen extends StatelessWidget {
  final Receita receita;
  final StorageService storage = StorageService();

  DetalhesScreen({super.key, required this.receita});

  Future<void> favoritar(BuildContext context) async {
    await storage.salvarFavorito(receita);

    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Receita adicionada aos favoritos.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(receita.nome)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => favoritar(context),
        icon: const Icon(Icons.favorite),
        label: const Text('Favoritar'),
      ),
      body: ListView(
        children: [
          Stack(
            children: [
              SizedBox(
                width: double.infinity,
                height: 220,
                child: receita.imagemUrl.isEmpty
                    ? Container(
                        color: const Color(0xFFFFE4CF),
                        child: const Icon(Icons.restaurant_menu, size: 80, color: Color(0xFFD35400)),
                      )
                    : Image.network(
                        receita.imagemUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          color: const Color(0xFFFFE4CF),
                          child: const Icon(Icons.restaurant_menu, size: 80, color: Color(0xFFD35400)),
                        ),
                      ),
              ),
              Positioned(
                left: 16,
                right: 16,
                bottom: 16,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.62),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    receita.nome,
                    style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Wrap(
              spacing: 16,
              runSpacing: 10,
              children: [
                InfoItem(icon: Icons.category, texto: receita.categoria),
                InfoItem(icon: Icons.public, texto: receita.area),
                InfoItem(icon: Icons.timer, texto: receita.tempoPreparo.toString() + ' min'),
                InfoItem(icon: Icons.signal_cellular_alt, texto: receita.dificuldade),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Text('Ingredientes', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ),
          ...receita.ingredientes.map(
            (ingrediente) => ListTile(
              leading: const Icon(Icons.check_circle_outline, color: Color(0xFFD35400)),
              title: Text(ingrediente),
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 4),
            child: Text('Modo de preparo', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ),
          ...List.generate(receita.modoPreparo.length, (index) {
            return ListTile(
              leading: CircleAvatar(
                backgroundColor: const Color(0xFFD35400),
                foregroundColor: Colors.white,
                child: Text((index + 1).toString()),
              ),
              title: Text(receita.modoPreparo[index]),
            );
          }),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}
