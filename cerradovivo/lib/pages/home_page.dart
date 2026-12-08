import 'package:material_ui/material_ui.dart';
import 'package:cerradovivo/pages/especies_page.dart';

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
              const Icon(Icons.park, size: 96, color: Color(0xFF4CAF50)),
              const SizedBox(height: 8),
              Text(
                'Conheça o Cerrado e suas espécies',
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              Text(
                'O Cerrado é o segundo maior bioma do Brasil, com uma biodiversidade única e ameaçada. Explore as espécies de fauna e flora que habitam essa região e descubra a importância de sua preservação.',
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const Spacer(),
              FilledButton.icon(
                onPressed: () => _abrir(context, const EspeciesPage()),
                icon: const Icon(Icons.search),
                label: const Text('Explorar Espécies'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
