import 'package:material_ui/material_ui.dart';
import 'package:cerradovivo/models/clima.dart';
import 'package:cerradovivo/services/clima_service.dart';

class ClimaPage extends StatefulWidget {
  const ClimaPage({super.key});

  @override
  State<ClimaPage> createState() => _ClimaPageState();
}

class _ClimaPageState extends State<ClimaPage> {
  final _service = ClimaService();
  late Future<Clima> _future;

  @override
  void initState() {
    super.initState();
    _future = _service.buscar();
  }

  void recarregar() => setState(() {
    _future = _service.buscar();
  });

  // Faixas de referencia - Defesa Civil
  (String, Color) _alerta(int u) {
    if (u < 12) return ('Emergência: umidade crítica', Colors.red);
    if (u < 20) return ('Alerta: evite atividades físcias ', Colors.orange);
    if (u < 30) return ('Atenção: hidrata-se', Colors.yellow);
    return ('Umidade adequada', Colors.green);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Clima no cerrado'),
        actions: [
          IconButton(
            tooltip: 'Atualizar',
            onPressed: recarregar,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: FutureBuilder<Clima>(
        future: _future,
        builder: (context, snap) {
          // 1 - Carregando
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          // 2 - Error
          if (snap.hasError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.cloud_off, size: 48),
                  const SizedBox(height: 8),
                  const Text('Não foi possível carregar os dados'),
                  TextButton(
                    onPressed: recarregar,
                    child: const Text('Tentar novamente'),
                  ),
                ],
              ),
            );
          }
          // 3 - Sucesso
          final c = snap.data!;
          final (mensagem, cor) = _alerta(c.umidade);
          return Container(
            width: double.infinity,
            height: double.infinity,
            color: cor.withValues(alpha: 0.20),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.water_drop, size: 64, color: Colors.blue),
                Text(
                  '${c.umidade}%',
                  style: Theme.of(context).textTheme.displayMedium,
                ),
                Text(
                  'Umidade relativa -'
                  '${c.temperatura.toStringAsFixed(1)} C',
                ),
                const SizedBox(height: 16),
                Chip(
                  label: Text(mensagem),
                  backgroundColor: cor.withValues(alpha: 0.15),
                ),
                const SizedBox(height: 8),
                const Text('Local: Brasília-Df'),
              ],
            ),
            ),
          );
        },
      ),
    );
  }
}