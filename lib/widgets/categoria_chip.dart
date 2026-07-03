import 'package:flutter/material.dart';

class CategoriaChip extends StatelessWidget {
  final String categoria;
  final bool selecionada;
  final VoidCallback onTap;

  const CategoriaChip({
    super.key,
    required this.categoria,
    required this.selecionada,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(categoria),
        selected: selecionada,
        onSelected: (_) => onTap(),
        selectedColor: const Color(0xFFFFD8B8),
        avatar: Icon(
          selecionada ? Icons.check_circle : Icons.local_dining,
          size: 18,
          color: const Color(0xFFD35400),
        ),
      ),
    );
  }
}
