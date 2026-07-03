class Usuario {
  String nome;

  Usuario(this.nome);

  String get apresentacao => 'Bem-vindo, $nome';
}

class UsuarioAutor extends Usuario {
  int receitasEnviadas;

  UsuarioAutor(super.nome, this.receitasEnviadas);

  @override
  String get apresentacao => '$nome cadastrou $receitasEnviadas receita(s) no aplicativo';
}
