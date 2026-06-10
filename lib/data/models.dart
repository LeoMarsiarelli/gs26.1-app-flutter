// Modelos de dominio do AgroOrbital.
// Espelham as entidades do backend Spring Boot (Disciplina 2)
// e do app Android (Disciplina 4) para manter coerencia entre as entregas.

class Produtor {
  final int id;
  final String cpf;
  final String nome;
  final String email;
  final String telefone;

  const Produtor({
    required this.id,
    required this.cpf,
    required this.nome,
    required this.email,
    required this.telefone,
  });
}

class Satelite {
  final int id;
  final String nome;
  final String operador;
  final double resolucaoMetros;
  final String dataLancamento;
  final bool ativo;

  const Satelite({
    required this.id,
    required this.nome,
    required this.operador,
    required this.resolucaoMetros,
    required this.dataLancamento,
    required this.ativo,
  });
}

class Propriedade {
  final int id;
  final String nome;
  final String municipio;
  final String uf;
  final double areaHectares;
  final int modulosFiscais;
  final int produtorId;
  final String produtorNome;

  const Propriedade({
    required this.id,
    required this.nome,
    required this.municipio,
    required this.uf,
    required this.areaHectares,
    required this.modulosFiscais,
    required this.produtorId,
    required this.produtorNome,
  });
}

enum TipoAlerta {
  estresseHidrico('Estresse hidrico'),
  riscoGeada('Risco de geada'),
  focoCalor('Foco de calor'),
  anomaliaNdvi('Anomalia NDVI'),
  indicativoDesmatamento('Indicativo de desmatamento');

  const TipoAlerta(this.descricao);
  final String descricao;
}

class Alerta {
  final int id;
  final TipoAlerta tipo;
  final String descricao;
  final int severidade; // 1 a 5
  final String dataDeteccao;
  final bool enviado;
  final int propriedadeId;
  final String propriedadeNome;
  final int sateliteId;
  final String sateliteNome;

  const Alerta({
    required this.id,
    required this.tipo,
    required this.descricao,
    required this.severidade,
    required this.dataDeteccao,
    required this.enviado,
    required this.propriedadeId,
    required this.propriedadeNome,
    required this.sateliteId,
    required this.sateliteNome,
  });
}
