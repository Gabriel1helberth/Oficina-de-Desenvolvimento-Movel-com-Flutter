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

  // Capitais do Cerrado
  static const List<Map<String, dynamic>> _cidades = [
    {'nome': 'Brasília-DF', 'latitude': -15.80, 'longitude': -47.89},
    {'nome': 'Goiânia-GO', 'latitude': -16.68, 'longitude': -49.25},
    {'nome': 'Cuiabá-MT', 'latitude': -15.60, 'longitude': -56.10},
    {'nome': 'Palmas-TO', 'latitude': -10.17, 'longitude': -48.33},
    {'nome': 'Campo Grande-MS', 'latitude': -20.44, 'longitude': -54.64},
  ];

  late Map<String, dynamic> _cidadeSelecionada;

  @override
  void initState() {
    super.initState();
    _cidadeSelecionada = _cidades.first;
    _future = _buscarClima();
  }

  Future<Clima> _buscarClima() async {
    final json = await _service.buscar(
      latitude: _cidadeSelecionada['latitude'] as double,
      longitude: _cidadeSelecionada['longitude'] as double,
    );
    return Clima.fromJson(json);
  }

  void _recarregar() => setState(() {
        _future = _buscarClima();
      });

  void _selecionarCidade(Map<String, dynamic>? cidade) {
    if (cidade == null) return;
    setState(() {
      _cidadeSelecionada = cidade;
      _future = _buscarClima();
    });
  }

  // Faixas de referência - Defesa Civil
  (String, Color) _alerta(int u) {
    if (u < 12) return ('Emergência: umidade crítica', Colors.red);
    if (u < 20) return ('Alerta: evite atividades físicas', Colors.orange);
    if (u < 30) return ('Atenção: hidrate-se', Colors.amber);
    return ('Umidade adequada', Colors.green);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Clima no Cerrado'),
        actions: [
          IconButton(
            tooltip: 'Atualizar',
            onPressed: _recarregar,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: DropdownButtonFormField<Map<String, dynamic>>(
              initialValue: _cidadeSelecionada,
              decoration: const InputDecoration(
                labelText: 'Selecione a cidade',
                border: OutlineInputBorder(),
              ),
              items: _cidades
                  .map((cidade) => DropdownMenuItem(
                        value: cidade,
                        child: Text(cidade['nome'] as String),
                      ))
                  .toList(),
              onChanged: _selecionarCidade,
            ),
          ),
          Expanded(
            child: FutureBuilder<Clima>(
              future: _future,
              builder: (context, snap) {
                // 1 - Carregando
                if (snap.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                // 2 - Erro
                if (snap.hasError || !snap.hasData) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.cloud_off, size: 48),
                        const SizedBox(height: 8),
                        const Text('Não foi possível carregar os dados'),
                        TextButton(
                          onPressed: _recarregar,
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
                  color: cor.withValues(alpha: 0.20),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.water_drop,
                            size: 64, color: Colors.blue),
                        Text(
                          '${c.umidade}%',
                          style: Theme.of(context).textTheme.displayMedium,
                        ),
                        Text(
                          'Umidade relativa - '
                          '${c.temperatura.toStringAsFixed(1)} °C',
                        ),
                        const SizedBox(height: 16),
                        Chip(
                          label: Text(
                            mensagem,
                            style: const TextStyle(
                              color: Colors.black87,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          backgroundColor: cor.withValues(alpha: 0.35),
                          side: BorderSide(color: cor),
                        ),
                        const SizedBox(height: 8),
                        Text('Local: ${_cidadeSelecionada['nome']}'),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
