import 'package:flutter/material.dart';

import '../models/usuario.dart';
import '../services/storage_service.dart';
import 'cadastro_receita_screen.dart';

class PerfilScreen extends StatefulWidget {
  const PerfilScreen({super.key});

  @override
  State<PerfilScreen> createState() => _PerfilScreenState();
}

class _PerfilScreenState extends State<PerfilScreen> {
  final StorageService storage = StorageService();
  final TextEditingController nomeController = TextEditingController();

  UsuarioAutor usuario = UsuarioAutor('Visitante', 0);

  @override
  void initState() {
    super.initState();
    carregarPerfil();
  }

  @override
  void dispose() {
    nomeController.dispose();
    super.dispose();
  }

  Future<void> carregarPerfil() async {
    final nome = await storage.obterNome();
    final receitas = await storage.obterReceitasCriadas();

    setState(() {
      usuario = UsuarioAutor(nome, receitas.length);
      nomeController.text = nome == 'Visitante' ? '' : nome;
    });
  }

  Future<void> salvarNome() async {
    final nome = nomeController.text.trim();

    if (nome.length < 3) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Informe um nome com pelo menos 3 letras.')),
      );
      return;
    }

    await storage.salvarNome(nome);
    await carregarPerfil();

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Perfil atualizado.')),
    );
  }

  Future<void> abrirCadastroReceita() async {
    final resultado = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CadastroReceitaScreen()),
    );

    if (resultado == true) {
      carregarPerfil();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Perfil')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const CircleAvatar(
            radius: 48,
            backgroundColor: Color(0xFFD35400),
            child: Icon(Icons.person, size: 56, color: Colors.white),
          ),
          const SizedBox(height: 16),
          Text(
            usuario.apresentacao,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          TextField(
            controller: nomeController,
            decoration: const InputDecoration(
              labelText: 'Nome do usuario',
              prefixIcon: Icon(Icons.person),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 48,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.save),
              label: const Text('Salvar perfil'),
              onPressed: salvarNome,
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 48,
            child: OutlinedButton.icon(
              icon: const Icon(Icons.add),
              label: const Text('Cadastrar nova receita'),
              onPressed: abrirCadastroReceita,
            ),
          ),
          const SizedBox(height: 20),
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Use o cadastro para registrar receitas autorais. Elas ficam salvas localmente com SharedPreferences e aparecem na tela inicial ao reiniciar o aplicativo.',
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
