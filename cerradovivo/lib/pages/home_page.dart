import 'package:material_ui/material_ui.dart';
import 'package:cerradovivo/pages/especies_page.dart';
import 'package:cerradovivo/pages/meus_avistamentos_page.dart';
import 'package:cerradovivo/pages/novo_avistamento_page.dart';
import 'package:cerradovivo/pages/clima_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _abrir(BuildContext context, Widget pagina) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => pagina));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cerrado Vivo')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 24),
              const Icon(Icons.park, size: 96, color: Color.fromARGB(255, 4, 222, 11)),
              const SizedBox(height: 8),
              Text(
                'Conheça o Cerrado e suas espécies',
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'O Cerrado é o segundo maior bioma do Brasil, com uma biodiversidade única e ameaçada. Explore as espécies de fauna e flora que habitam essa região e descubra a importância de sua preservação.',
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const Row(
              children: [
                Expanded(child: _Destaque(valor: '2º', legenda: 'maior bioma\ndo Brasil')),
                SizedBox(width: 8),
                Expanded(child: _Destaque(valor: '~5%', legenda: 'da biodiversidade\ndo planeta')),
                SizedBox(width: 8),                                              
                Expanded(child: _Destaque(valor: '+12 mil', legenda: 'espécies de\nplantas')), 
              ],
            ),
              const Spacer(),
              FilledButton.icon(
                onPressed: () => _abrir(context, const EspeciesPage()),
                icon: const Icon(Icons.search),
                label: const Text('Explorar espécies'),
              ),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: () => _abrir(context, const NovoAvistamentoPage()),
                icon: const Icon(Icons.add_location_alt),
                label: const Text('Registrar avistamento'),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () => _abrir(context, const MeusAvistamentosPage()),
                icon: const Icon(Icons.list),
                label: const Text('Meus avistamentos'),
              ),
              
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () => _abrir(context, const ClimaPage()),
                icon: const Icon(Icons.water_drop),
                label: const Text('Clima e umidade'),
              ),
              // Animação simples para o cabeçalho
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: const Duration(milliseconds: 600),
                builder: (context, v, child) => Opacity(
                  opacity: v,
                  child: Transform.translate(
                    offset: Offset(0, 20 * (1 - v)),
                    child: child,
                  ),
                ),
                child: const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
// Nova classe Destaque
class _Destaque extends StatelessWidget {
  final String valor;
  final String legenda;

  const _Destaque({required this.valor, required this.legenda});

  @override
  Widget build(BuildContext context) {
    final cores = Theme.of(context).colorScheme;
    final textos = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: cores.secondaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            valor,
            style: textos.titleMedium?.copyWith(
              color: cores.onSecondaryContainer,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            legenda,
            textAlign: TextAlign.center,
            // Texto em negrito para as infromações em destaque
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}