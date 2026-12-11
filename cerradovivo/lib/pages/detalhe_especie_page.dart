import 'package:material_ui/material_ui.dart';
import 'package:cerradovivo/models/especie.dart';
import 'package:cerradovivo/widgets/status_chip.dart';
import 'package:provider/provider.dart';
import 'package:cerradovivo/providers/favoritos_provider.dart';

class DetalheEspeciePage extends StatelessWidget {
  final Especie especie;

  const DetalheEspeciePage({super.key, required this.especie});

  @override
  Widget build(BuildContext context) {
    final fauna = especie.tipo == TipoEspecie.fauna;
    final textos = Theme.of(context).textTheme;
    final favoritos = context.watch<FavoritosProvider>();
    final favorito = favoritos.isFavorito(especie.nomeCientifico);
    
    return Scaffold(
      appBar: AppBar(
        title: Text(especie.nome),
        actions: [
          IconButton(
            tooltip: favorito ? 'Remover dos favoritos' : 'Adiconar aos favoritos',
            icon: Icon(
              favorito ? Icons.favorite : Icons.favorite_border,
              color: favorito ? Colors.red : null,
            ),
            onPressed: () => favoritos.alternar(especie.nomeCientifico),
          ),
        ],
        ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Hero(
            tag: especie.nomeCientifico,
            child: Icon(
              fauna ? Icons.pets : Icons.eco,
              size: 120,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            especie.nome,
            textAlign: TextAlign.center,
            style: textos.headlineMedium,
          ),
          Text(
            especie.nomeCientifico,
            textAlign: TextAlign.center,
            style: textos.headlineSmall?.copyWith(fontStyle: FontStyle.italic),
          ),
          const SizedBox(height: 16),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              Chip(
                avatar: Icon(
                  fauna ? Icons.pets : Icons.eco,
                  size: 18,
                  color: Color.fromARGB(255, 75, 67, 0),
                ),
                label: Text(fauna ? 'Fauna' : 'Flora'),
              ),
              StatusChip(especie: especie),
            ],
          ), //Wrap
          const SizedBox(height: 24),
          Text('Sobre', style: textos.titleLarge),
          const SizedBox(height: 8),
          Text(especie.descricao, style: textos.bodyLarge),
          
          const SizedBox(height: 24),
          Text('Família', style: textos.titleLarge),
          const SizedBox(height: 8),
          Text(especie.familia, style: textos.bodyLarge),
        ],
      ),
    );
  }
}
