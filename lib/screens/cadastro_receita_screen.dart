import 'package:flutter/material.dart';

import '../models/receita.dart';
import '../services/storage_service.dart';

class CadastroReceitaScreen extends StatefulWidget {
  const CadastroReceitaScreen({super.key});

  @override
  State<CadastroReceitaScreen> createState() => _CadastroReceitaScreenState();
}

class _CadastroReceitaScreenState extends State<CadastroReceitaScreen> {
  final _formKey = GlobalKey<FormState>();
  final StorageService storage = StorageService();

  final TextEditingController nomeController = TextEditingController();
  final TextEditingController categoriaController = TextEditingController();
  final TextEditingController ingredientesController = TextEditingController();
  final TextEditingController preparoController = TextEditingController();
  final TextEditingController tempoController = TextEditingController(text: '30');

  String dificuldade = 'Facil';

  @override
  void dispose() {
    nomeController.dispose();
    categoriaController.dispose();
    ingredientesController.dispose();
    preparoController.dispose();
    tempoController.dispose();
    super.dispose();
  }

  Future<void> salvar() async {
    if (_formKey.currentState!.validate()) {
      final receita = Receita(
        id: 'criada-' + DateTime.now().millisecondsSinceEpoch.toString(),
        nome: nomeController.text.trim(),
        categoria: categoriaController.text.trim(),
        area: 'Autoral',
        imagemUrl: '',
        tempoPreparo: int.parse(tempoController.text.trim()),
        dificuldade: dificuldade,
        ingredientes: ingredientesController.text
            .split('\n')
            .map((item) => item.trim())
            .where((item) => item.isNotEmpty)
            .toList(),
        modoPreparo: preparoController.text
            .split('\n')
            .map((item) => item.trim())
            .where((item) => item.isNotEmpty)
            .toList(),
      );

      await storage.salvarReceitaCriada(receita);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Receita cadastrada com sucesso.')),
      );
      Navigator.pop(context, true);
    }
  }

  String? validarObrigatorio(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Campo obrigatorio';
    }

    if (value.trim().length < 3) {
      return 'Informe pelo menos 3 caracteres';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cadastrar Receita')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nomeController,
                decoration: const InputDecoration(labelText: 'Nome da receita', prefixIcon: Icon(Icons.restaurant)),
                validator: validarObrigatorio,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: categoriaController,
                decoration: const InputDecoration(labelText: 'Categoria', prefixIcon: Icon(Icons.category)),
                validator: validarObrigatorio,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: tempoController,
                decoration: const InputDecoration(labelText: 'Tempo de preparo em minutos', prefixIcon: Icon(Icons.timer)),
                keyboardType: TextInputType.number,
                validator: (value) {
                  final numero = int.tryParse(value ?? '');
                  if (numero == null || numero <= 0) {
                    return 'Informe um tempo valido';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: dificuldade,
                decoration: const InputDecoration(labelText: 'Dificuldade', prefixIcon: Icon(Icons.signal_cellular_alt)),
                items: const [
                  DropdownMenuItem(value: 'Facil', child: Text('Facil')),
                  DropdownMenuItem(value: 'Media', child: Text('Media')),
                  DropdownMenuItem(value: 'Dificil', child: Text('Dificil')),
                ],
                onChanged: (value) {
                  setState(() {
                    dificuldade = value ?? 'Facil';
                  });
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: ingredientesController,
                minLines: 4,
                maxLines: 6,
                decoration: const InputDecoration(
                  labelText: 'Ingredientes, um por linha',
                  alignLabelWithHint: true,
                  prefixIcon: Icon(Icons.checklist),
                ),
                validator: validarObrigatorio,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: preparoController,
                minLines: 5,
                maxLines: 8,
                decoration: const InputDecoration(
                  labelText: 'Modo de preparo, um passo por linha',
                  alignLabelWithHint: true,
                  prefixIcon: Icon(Icons.format_list_numbered),
                ),
                validator: validarObrigatorio,
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.save),
                  label: const Text('Salvar receita'),
                  onPressed: salvar,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
