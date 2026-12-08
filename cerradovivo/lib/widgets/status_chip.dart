import 'package:cerradovivo/models/especie.dart';
import 'package:material_ui/material_ui.dart';

class StatusChip extends StatelessWidget {
    final Especie especie;
    const StatusChip({super.key, required this.especie});

    Color get _cor => switch (especie.status) {
    'LC' => Colors.green,
    'NT' => Colors.lightGreen,
    'VU' => Colors.yellow,
    'EN' => Colors.orange,
    'CR' => Colors.deepOrange,
    'EW' => Colors.red,
    'EX' => const Color.fromARGB(255, 92, 0, 0),
    _=> Colors.grey,
    };

    @override
    Widget build(BuildContext context) {
      return Chip(
        avatar: Icon(Icons.circle, color: _cor, size:10),
        label: Text('${especie.status} - ${especie.statusDescricao}'),
      );
    }
}