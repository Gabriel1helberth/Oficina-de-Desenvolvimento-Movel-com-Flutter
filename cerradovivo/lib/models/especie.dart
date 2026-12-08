enum TipoEspecie{ fauna, flora }

class Especie {
  final String nome;
  final String nomeCientifico;
  final TipoEspecie tipo;
  final String status;
  final String familia;
  final String descricao;

  const Especie({
    required this.nome,
    required this.nomeCientifico,
    required this.tipo,
    required this.status,
    required this.familia,
    required this.descricao,
  });

  bool get ameacada => const ['VU', 'EN', 'CR'].contains(status);

  String get statusDescricao => switch (status) {
    'LC' => 'Pouco preocupante',
    'NT' => 'Quase ameaçada',
    'VU' => 'Vulnerável',
    'EN' => 'Em perigo',
    'CR' => 'Criticamente em perigo',
    'EW' => 'Extinto na natureza',
    'EX' => 'Extinto',
    _=> 'Não avaliada', 
  };

}