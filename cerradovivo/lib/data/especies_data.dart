import 'package:cerradovivo/models/especie.dart';

const List<Especie> especiesCerrado = [
  Especie(
    tipo: TipoEspecie.fauna,
    nome: 'Lobo-guará',
    nomeCientifico: 'Chrysocyon brachyurus',
    descricao:
        'O lobo-guará é o maior canídeo da América do Sul e é conhecido por suas pernas longas e pelagem avermelhada. Ele desempenha um papel importante na dispersão de sementes e no equilíbrio ecológico do Cerrado.',
    status: 'NT',
  ),
  Especie(
    tipo: TipoEspecie.fauna,
    nome: 'Tamanduá-bandeira',
    nomeCientifico: 'Myrmecophaga tridactyla',
    descricao:
        'O tamanduá-bandeira é um mamífero nativo do Cerrado, conhecido por sua língua longa e adaptada para se alimentar de formigas e cupins. Ele é um animal solitário e desempenha um papel importante no controle de populações de insetos.',
    status: 'VU',
  ),
  Especie(
    tipo: TipoEspecie.fauna,
    nome: 'Arara-azul',
    nomeCientifico: 'Anodorhynchus hyacinthinus',
    descricao:
        'A arara-azul é uma espécie de ave nativa do Cerrado, conhecida por sua plumagem azul vibrante. Ela é considerada uma espécie ameaçada devido à perda de habitat e ao tráfico de animais silvestres.',
    status: 'EN',
  ),
];
