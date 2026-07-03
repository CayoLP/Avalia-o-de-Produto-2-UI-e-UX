class ReceitaBase {
  final String id;
  final String nome;
  final String categoria;

  ReceitaBase({required this.id, required this.nome, required this.categoria});

  String get resumo => '$nome - $categoria';
}

class Receita extends ReceitaBase {
  final String area;
  final String imagemUrl;
  final int tempoPreparo;
  final String dificuldade;
  final List<String> ingredientes;
  final List<String> modoPreparo;
  final bool origemOnline;

  Receita({
    required super.id,
    required super.nome,
    required super.categoria,
    required this.area,
    required this.imagemUrl,
    required this.tempoPreparo,
    required this.dificuldade,
    required this.ingredientes,
    required this.modoPreparo,
    this.origemOnline = false,
  });

  @override
  String get resumo => '$nome - $tempoPreparo min - $dificuldade';

  factory Receita.fromMealDb(Map<String, dynamic> json) {
    final ingredientes = <String>[];
    for (int i = 1; i <= 20; i++) {
      final ingrediente = (json['strIngredient$i'] ?? '').toString().trim();
      final medida = (json['strMeasure$i'] ?? '').toString().trim();
      if (ingrediente.isNotEmpty) {
        ingredientes.add(medida.isEmpty ? ingrediente : '$medida $ingrediente');
      }
    }

    return Receita(
      id: json['idMeal']?.toString() ?? DateTime.now().millisecondsSinceEpoch.toString(),
      nome: json['strMeal']?.toString() ?? 'Receita sem nome',
      categoria: json['strCategory']?.toString() ?? 'Geral',
      area: json['strArea']?.toString() ?? 'Internacional',
      imagemUrl: json['strMealThumb']?.toString() ?? '',
      tempoPreparo: 45,
      dificuldade: 'Media',
      ingredientes: ingredientes,
      modoPreparo: _separarPassos(json['strInstructions']?.toString() ?? 'Modo de preparo nao informado.'),
      origemOnline: true,
    );
  }

  factory Receita.fromJson(Map<String, dynamic> json) {
    return Receita(
      id: json['id'].toString(),
      nome: json['nome'].toString(),
      categoria: json['categoria'].toString(),
      area: json['area'].toString(),
      imagemUrl: json['imagemUrl'].toString(),
      tempoPreparo: int.tryParse(json['tempoPreparo'].toString()) ?? 30,
      dificuldade: json['dificuldade'].toString(),
      ingredientes: List<String>.from(json['ingredientes'] ?? []),
      modoPreparo: List<String>.from(json['modoPreparo'] ?? []),
      origemOnline: json['origemOnline'] == true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nome': nome,
      'categoria': categoria,
      'area': area,
      'imagemUrl': imagemUrl,
      'tempoPreparo': tempoPreparo,
      'dificuldade': dificuldade,
      'ingredientes': ingredientes,
      'modoPreparo': modoPreparo,
      'origemOnline': origemOnline,
    };
  }

  static List<String> _separarPassos(String texto) {
    return texto
        .replaceAll('\r', '')
        .split(RegExp(r'\n+|\.\s+'))
        .map((passo) => passo.trim())
        .where((passo) => passo.isNotEmpty)
        .toList();
  }

  static List<Receita> receitasIniciais() {
    return [
      Receita(
        id: 'local-1',
        nome: 'Panqueca de Frango',
        categoria: 'Massas',
        area: 'Brasileira',
        imagemUrl: '',
        tempoPreparo: 50,
        dificuldade: 'Media',
        ingredientes: ['2 xicaras de leite', '2 ovos', '1 xicara de farinha de trigo', '1 peito de frango desfiado', 'Molho de tomate', 'Queijo ralado'],
        modoPreparo: ['Bata leite, ovos e farinha ate formar uma massa lisa.', 'Prepare discos finos em frigideira untada.', 'Refogue o frango desfiado com molho de tomate.', 'Recheie as panquecas, cubra com molho e queijo.', 'Leve ao forno por 15 minutos.'],
      ),
      Receita(
        id: 'local-2',
        nome: 'Risoto de Legumes',
        categoria: 'Vegetariana',
        area: 'Italiana',
        imagemUrl: '',
        tempoPreparo: 40,
        dificuldade: 'Media',
        ingredientes: ['1 xicara de arroz arboreo', '1 cenoura picada', '1 abobrinha picada', 'Caldo de legumes', 'Queijo parmesao', 'Cebola e alho'],
        modoPreparo: ['Refogue cebola e alho.', 'Adicione o arroz e mexa por dois minutos.', 'Acrescente caldo aos poucos, mexendo sempre.', 'Junte os legumes quando o arroz estiver quase macio.', 'Finalize com parmesao e sirva quente.'],
      ),
      Receita(
        id: 'local-3',
        nome: 'Bolo de Cenoura',
        categoria: 'Sobremesas',
        area: 'Brasileira',
        imagemUrl: '',
        tempoPreparo: 60,
        dificuldade: 'Facil',
        ingredientes: ['3 cenouras', '3 ovos', '1 xicara de oleo', '2 xicaras de acucar', '2 xicaras de farinha', '1 colher de fermento'],
        modoPreparo: ['Bata cenoura, ovos e oleo no liquidificador.', 'Misture com acucar, farinha e fermento.', 'Despeje em forma untada.', 'Asse por aproximadamente 40 minutos.', 'Cubra com calda de chocolate se desejar.'],
      ),
      Receita(
        id: 'local-4',
        nome: 'Salada Tropical',
        categoria: 'Saladas',
        area: 'Brasileira',
        imagemUrl: '',
        tempoPreparo: 20,
        dificuldade: 'Facil',
        ingredientes: ['Alface', 'Rucula', 'Manga em cubos', 'Tomate cereja', 'Castanhas', 'Azeite e limao'],
        modoPreparo: ['Lave e seque as folhas.', 'Corte manga e tomate.', 'Misture tudo em uma travessa.', 'Finalize com castanhas, azeite, limao e sal.'],
      ),
    ];
  }
}
