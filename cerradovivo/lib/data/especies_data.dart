import 'package:cerradovivo/models/especie.dart';

const List<Especie> especiesCerrado = [
  Especie(
    tipo: TipoEspecie.fauna,
    nome: 'Lobo-guará',
    nomeCientifico: 'Chrysocyon brachyurus',
    descricao:
        'O lobo-guará é o maior canídeo da América do Sul e é conhecido por suas pernas longas e pelagem avermelhada. Ele desempenha um papel importante na dispersão de sementes e no equilíbrio ecológico do Cerrado.',
    familia: 'Canidae',
    status: 'NT',
  ),
  Especie(
    tipo: TipoEspecie.fauna,
    nome: 'Tamanduá-bandeira',
    nomeCientifico: 'Myrmecophaga tridactyla',
    descricao:
        'O tamanduá-bandeira é um mamífero nativo do Cerrado, conhecido por sua língua longa e adaptada para se alimentar de formigas e cupins. Ele é um animal solitário e desempenha um papel importante no controle de populações de insetos.',
    familia: 'Myrmecophagidae',
    status: 'VU',
  ),
  Especie(
    tipo: TipoEspecie.fauna,
    nome: 'Arara-azul',
    nomeCientifico: 'Anodorhynchus hyacinthinus',
    descricao:
        'A arara-azul é uma espécie de ave nativa do Cerrado, conhecida por sua plumagem azul vibrante. Ela é considerada uma espécie ameaçada devido à perda de habitat e ao tráfico de animais silvestres.',
    familia: 'Psittacidae',
    status: 'EN',
  ),
  Especie(
    tipo: TipoEspecie.flora,
    nome: 'Pequizeiro',
    nomeCientifico: 'Caryocar brasiliense',
    descricao:
        'Uma árvore nativa do Cerrado brasileiro, com distribuição principalmente nos estados do centro-oeste e parte da região nordeste. Encontrada em solos com baixa disponibilidade de nutrientes, esta espécie não acumula alumínio em suas folhas como outras adaptadas ao Cerrado.',
    familia: 'Caryocaraceae',
    status: 'VU',
  ),
  Especie(
    tipo: TipoEspecie.flora,
    nome: 'Baru',
    nomeCientifico: 'Dipteryx alata',
    descricao:
        'É uma árvore leguminosa nativa do Cerrado brasileiro muito valorizada por produzir uma amêndoa comestível altamente nutritiva, conhecida como a castanha do Cerrado',
    familia: 'Fabaceae',
    status: 'VU',
  ),
  Especie(
    tipo: TipoEspecie.flora,
    nome: 'Jatobá',
    nomeCientifico: 'Hymenaea courbaril',
    descricao:
        'é uma árvore nativa e de grande porte do Brasil, típica do Cerrado e da Amazônia, muito valorizada por sua madeira nobre e pelo seu fruto comestível de casca dura e polpa farinácea.',
    familia: 'Fabaceae',
    status: 'LC',
  ),
];
