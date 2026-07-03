import 'package:flutter/material.dart';

import '../models/receita.dart';
import 'info_item.dart';

class ReceitaCard extends StatelessWidget {
  final Receita receita;
  final VoidCallback onTap;
  final VoidCallback onFavoritar;

  const ReceitaCard({
    super.key,
    required this.receita,
    required this.onTap,
    required this.onFavoritar,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SizedBox(
                  width: 96,
                  height: 96,
                  child: receita.imagemUrl.isEmpty
                      ? Container(
                          color: const Color(0xFFFFE4CF),
                          child: const Icon(Icons.restaurant, color: Color(0xFFD35400), size: 42),
                        )
                      : Image.network(
                          receita.imagemUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            color: const Color(0xFFFFE4CF),
                            child: const Icon(Icons.restaurant, color: Color(0xFFD35400)),
                          ),
                        ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      receita.nome,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    Text(receita.categoria),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 12,
                      runSpacing: 8,
                      children: [
                        InfoItem(icon: Icons.timer, texto: receita.tempoPreparo.toString() + ' min'),
                        InfoItem(icon: Icons.signal_cellular_alt, texto: receita.dificuldade),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Favoritar',
                icon: const Icon(Icons.favorite_border),
                color: const Color(0xFFD35400),
                onPressed: onFavoritar,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
