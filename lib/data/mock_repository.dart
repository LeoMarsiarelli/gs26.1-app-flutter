import 'models.dart';

// Repositorio em memoria com dados mockados.
// Reproduz a carga inicial do backend Spring Boot para manter coerencia
// visual entre os apps (Android, Flutter) e o microsservico.
class MockRepository {
  MockRepository._();

  // ============= PRODUTORES =============
  static const List<Produtor> produtores = <Produtor>[
    Produtor(
      id: 1,
      cpf: '111.111.111-11',
      nome: 'Joao da Silva',
      email: 'joao@email.com',
      telefone: '(13) 91111-1111',
    ),
    Produtor(
      id: 2,
      cpf: '222.222.222-22',
      nome: 'Maria dos Santos',
      email: 'maria@email.com',
      telefone: '(13) 92222-2222',
    ),
    Produtor(
      id: 3,
      cpf: '333.333.333-33',
      nome: 'Pedro Oliveira',
      email: 'pedro@email.com',
      telefone: '(13) 93333-3333',
    ),
    Produtor(
      id: 4,
      cpf: '444.444.444-44',
      nome: 'Ana Beatriz Lima',
      email: 'ana@email.com',
      telefone: '(13) 94444-4444',
    ),
  ];

  // ============= SATELITES =============
  static const List<Satelite> satelites = <Satelite>[
    Satelite(
      id: 1,
      nome: 'CBERS-4A',
      operador: 'INPE / CRESDA',
      resolucaoMetros: 2.0,
      dataLancamento: '20/12/2019',
      ativo: true,
    ),
    Satelite(
      id: 2,
      nome: 'Sentinel-2',
      operador: 'ESA (Copernicus)',
      resolucaoMetros: 10.0,
      dataLancamento: '23/06/2015',
      ativo: true,
    ),
    Satelite(
      id: 3,
      nome: 'Landsat 9',
      operador: 'USGS / NASA',
      resolucaoMetros: 15.0,
      dataLancamento: '27/09/2021',
      ativo: true,
    ),
    Satelite(
      id: 4,
      nome: 'MODIS',
      operador: 'NASA',
      resolucaoMetros: 250.0,
      dataLancamento: '18/12/1999',
      ativo: true,
    ),
  ];

  // ============= PROPRIEDADES =============
  static const List<Propriedade> propriedades = <Propriedade>[
    Propriedade(
      id: 1,
      nome: 'Sitio Boa Vista',
      municipio: 'Jacupiranga',
      uf: 'SP',
      areaHectares: 42.5,
      modulosFiscais: 3,
      produtorId: 1,
      produtorNome: 'Joao da Silva',
    ),
    Propriedade(
      id: 2,
      nome: 'Fazenda Santa Luzia',
      municipio: 'Registro',
      uf: 'SP',
      areaHectares: 180.0,
      modulosFiscais: 6,
      produtorId: 2,
      produtorNome: 'Maria dos Santos',
    ),
    Propriedade(
      id: 3,
      nome: 'Chacara Recanto Verde',
      municipio: 'Cananeia',
      uf: 'SP',
      areaHectares: 18.7,
      modulosFiscais: 1,
      produtorId: 3,
      produtorNome: 'Pedro Oliveira',
    ),
    Propriedade(
      id: 4,
      nome: 'Sitio dos Coqueiros',
      municipio: 'Iguape',
      uf: 'SP',
      areaHectares: 75.3,
      modulosFiscais: 4,
      produtorId: 4,
      produtorNome: 'Ana Beatriz Lima',
    ),
    Propriedade(
      id: 5,
      nome: 'Fazenda Tres Riachos',
      municipio: 'Adrianopolis',
      uf: 'PR',
      areaHectares: 220.0,
      modulosFiscais: 8,
      produtorId: 2,
      produtorNome: 'Maria dos Santos',
    ),
    Propriedade(
      id: 6,
      nome: 'Chacara Sao Joao',
      municipio: 'Sete Barras',
      uf: 'SP',
      areaHectares: 12.4,
      modulosFiscais: 1,
      produtorId: 1,
      produtorNome: 'Joao da Silva',
    ),
  ];

  // ============= ALERTAS =============
  static const List<Alerta> alertas = <Alerta>[
    Alerta(
      id: 1,
      tipo: TipoAlerta.estresseHidrico,
      descricao: 'NDVI 35% abaixo da media historica nos ultimos 14 dias',
      severidade: 3,
      dataDeteccao: 'Hoje, 08:12',
      enviado: false,
      propriedadeId: 1,
      propriedadeNome: 'Sitio Boa Vista',
      sateliteId: 2,
      sateliteNome: 'Sentinel-2',
    ),
    Alerta(
      id: 2,
      tipo: TipoAlerta.focoCalor,
      descricao: '3 focos de calor detectados dentro do poligono',
      severidade: 5,
      dataDeteccao: 'Hoje, 14:30',
      enviado: true,
      propriedadeId: 2,
      propriedadeNome: 'Fazenda Santa Luzia',
      sateliteId: 4,
      sateliteNome: 'MODIS',
    ),
    Alerta(
      id: 3,
      tipo: TipoAlerta.riscoGeada,
      descricao: 'Previsao de geada agricola para os proximos 2 dias',
      severidade: 4,
      dataDeteccao: 'Ontem, 22:05',
      enviado: false,
      propriedadeId: 3,
      propriedadeNome: 'Chacara Recanto Verde',
      sateliteId: 1,
      sateliteNome: 'CBERS-4A',
    ),
    Alerta(
      id: 4,
      tipo: TipoAlerta.indicativoDesmatamento,
      descricao: 'Possivel desmatamento de 0,8 ha detectado no quadrante NE',
      severidade: 5,
      dataDeteccao: 'Hoje, 11:45',
      enviado: false,
      propriedadeId: 4,
      propriedadeNome: 'Sitio dos Coqueiros',
      sateliteId: 3,
      sateliteNome: 'Landsat 9',
    ),
    Alerta(
      id: 5,
      tipo: TipoAlerta.anomaliaNdvi,
      descricao: 'Queda atipica de NDVI no quadrante sul, possivel ataque de pragas',
      severidade: 3,
      dataDeteccao: 'Ha 2 dias',
      enviado: true,
      propriedadeId: 5,
      propriedadeNome: 'Fazenda Tres Riachos',
      sateliteId: 2,
      sateliteNome: 'Sentinel-2',
    ),
    Alerta(
      id: 6,
      tipo: TipoAlerta.estresseHidrico,
      descricao: 'Indicio de seca prolongada na zona oeste da propriedade',
      severidade: 2,
      dataDeteccao: 'Ha 3 dias',
      enviado: true,
      propriedadeId: 6,
      propriedadeNome: 'Chacara Sao Joao',
      sateliteId: 2,
      sateliteNome: 'Sentinel-2',
    ),
    Alerta(
      id: 7,
      tipo: TipoAlerta.focoCalor,
      descricao: 'Foco isolado detectado proximo a divisa norte',
      severidade: 2,
      dataDeteccao: 'Ha 5 dias',
      enviado: true,
      propriedadeId: 1,
      propriedadeNome: 'Sitio Boa Vista',
      sateliteId: 4,
      sateliteNome: 'MODIS',
    ),
    Alerta(
      id: 8,
      tipo: TipoAlerta.anomaliaNdvi,
      descricao: 'Variabilidade fora do esperado para a cultura',
      severidade: 1,
      dataDeteccao: 'Ha 1 semana',
      enviado: true,
      propriedadeId: 2,
      propriedadeNome: 'Fazenda Santa Luzia',
      sateliteId: 3,
      sateliteNome: 'Landsat 9',
    ),
  ];

  // ============= METODOS DE FILTRO =============

  static List<Propriedade> propriedadesPorUf(String uf) {
    if (uf.isEmpty || uf == 'Todas') return propriedades;
    return propriedades.where((p) => p.uf == uf).toList();
  }

  static Propriedade? propriedadePorId(int id) {
    try {
      return propriedades.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  static List<Alerta> alertasPorPropriedade(int propriedadeId) {
    return alertas.where((a) => a.propriedadeId == propriedadeId).toList();
  }

  static List<Alerta> alertasPorSeveridadeMinima(int min) {
    return alertas.where((a) => a.severidade >= min).toList();
  }

  static List<String> ufsDisponiveis() {
    final set = <String>{};
    for (final p in propriedades) {
      set.add(p.uf);
    }
    final lista = set.toList()..sort();
    return ['Todas', ...lista];
  }

  // ============= KPIs PARA HOME =============

  static int get totalPropriedades => propriedades.length;
  static int get totalSatelites => satelites.length;
  static int get totalAlertas => alertas.length;
  static int get alertasCriticos =>
      alertas.where((a) => a.severidade >= 4).length;
}
