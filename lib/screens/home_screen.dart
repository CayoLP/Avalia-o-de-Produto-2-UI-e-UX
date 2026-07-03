import 'package:flutter/material.dart';

import '../models/receita.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';
import '../widgets/categoria_chip.dart';
import '../widgets/receita_card.dart';
import 'detalhes_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService api = ApiService();
  final StorageService storage = StorageService();
  final TextEditingController buscaController = TextEditingController();

  List<Receita> receitas = [];
  List<Receita> receitasFiltradas = [];
  String categoriaSelecionada = 'Todas';
  bool carregando = true;
  bool buscandoOnline = false;

  @override
  void initState() {
    super.initState();
    carregarReceitas();
  }

  @override
  void dispose() {
    buscaController.dispose();
    super.dispose();
  }

  Future<void> carregarReceitas() async {
    final criadas = await storage.obterReceitasCriadas();
    final locais = Receita.receitasIniciais();
    List<Receita> online = [];

    try {
      online = await api.buscarReceitas('chicken');
    } catch (_) {
      online = [];
    }

    setState(() {
      receitas = [...criadas, ...locais, ...online];
      carregando = false;
    });

    filtrarReceitas();
  }

  void filtrarReceitas() {
    final termo = buscaController.text.toLowerCase().trim();

    setState(() {
      receitasFiltradas = receitas.where((receita) {
        final categoriaOk = categoriaSelecionada == 'Todas' || receita.categoria == categoriaSelecionada;
        final nomeOk = receita.nome.toLowerCase().contains(termo);
        final ingredienteOk = receita.ingredientes.any((item) => item.toLowerCase().contains(termo));
        return categoriaOk && (termo.isEmpty || nomeOk || ingredienteOk);
      }).toList();
    });
  }

  Future<void> pesquisarOnline() async {
    final termo = buscaController.text.trim();

    if (termo.length < 3) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Digite pelo menos 3 caracteres para buscar online.')),
      );
      return;
    }

    setState(() {
      buscandoOnline = true;
    });

    try {
      final resultado = await api.buscarReceitas(termo);
      final idsAtuais = receitas.map((receita) => receita.id).toSet();
      final novas = resultado.where((receita) => !idsAtuais.contains(receita.id)).toList();

      setState(() {
        receitas = [...receitas, ...novas];
      });
      filtrarReceitas();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nao foi possivel consultar a API agora.')),
      );
    } finally {
      if (mounted) {
        setState(() {
          buscandoOnline = false;
        });
      }
    }
  }

  Future<void> favoritar(Receita receita) async {
    await storage.salvarFavorito(receita);

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(receita.nome + ' foi salva nos favoritos.')),
    );
  }

  void abrirDetalhes(Receita receita) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetalhesScreen(receita: receita)),
    );
  }

  List<String> get categorias {
    final lista = receitas.map((receita) => receita.categoria).toSet().toList()..sort();
    return ['Todas', ...lista];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Receitas Culinarias')),
      body: carregando
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: TextField(
                    controller: buscaController,
                    onChanged: (_) => filtrarReceitas(),
                    decoration: InputDecoration(
                      labelText: 'Pesquisar por nome ou ingrediente',
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: IconButton(
                        tooltip: 'Buscar online',
                        icon: buscandoOnline
                            ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                            : const Icon(Icons.cloud_sync),
                        onPressed: buscandoOnline ? null : pesquisarOnline,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 48,
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    scrollDirection: Axis.horizontal,
                    itemCount: categorias.length,
                    itemBuilder: (context, index) {
                      final categoria = categorias[index];
                      return CategoriaChip(
                        categoria: categoria,
                        selecionada: categoriaSelecionada == categoria,
                        onTap: () {
                          setState(() {
                            categoriaSelecionada = categoria;
                          });
                          filtrarReceitas();
                        },
                      );
                    },
                  ),
                ),
                Expanded(
                  child: receitasFiltradas.isEmpty
                      ? const Center(child: Text('Nenhuma receita encontrada.'))
                      : ListView.builder(
                          itemCount: receitasFiltradas.length,
                          itemBuilder: (context, index) {
                            final receita = receitasFiltradas[index];
                            return ReceitaCard(
                              receita: receita,
                              onTap: () => abrirDetalhes(receita),
                              onFavoritar: () => favoritar(receita),
                            );
                          },
                        ),
                ),
              ],
            ),
    );
  }
}
