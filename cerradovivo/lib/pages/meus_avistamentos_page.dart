// meus_avistamentos_page.dart
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:cerradovivo/models/avistamento.dart';
import 'package:cerradovivo/pages/novo_avistamento_page.dart';
import 'package:cerradovivo/providers/avistamento_provider.dart';

class MeusAvistamentosPage extends StatelessWidget {
  const MeusAvistamentosPage({super.key});

  // Remove o avistamento do provider e avisa o usuário.
  // Usado tanto pelo gesto de deslizar quanto pelo botão de lixeira.
  void _remover(BuildContext context, Avistamento avistamento) {
    context.read<AvistamentoProvider>().remover(avistamento);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('${avistamento.especie.nome} removido')),
      );
  }

  @override
  Widget build(BuildContext context) {
    final itens = context.watch<AvistamentoProvider>().itens;
    return Scaffold(
      appBar: AppBar(title: const Text('Meus Avistamentos')),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Novo Avistamento',
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const NovoAvistamentoPage()),
        ),
        child: const Icon(Icons.add),
      ),
      body: itens.isEmpty
          ? const Center(child: Text('Nenhum avistamento registrado.'))
          : ListView.builder(
              itemCount: itens.length,
              itemBuilder: (_, index) {
                final avistamento = itens[index];
                return Dismissible(
                  // ObjectKey usa a identidade do objeto: cada avistamento
                  // tem uma chave única, mesmo com dados repetidos.
                  key: ObjectKey(avistamento),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (_) => _remover(context, avistamento),
                  child: ListTile(
                    leading:
                        CircleAvatar(child: Text('${avistamento.quantidade}')),
                    title: Text(avistamento.especie.nome),
                    subtitle: Text(
                        '${avistamento.local} - ${avistamento.dataFormatada}'),
                    trailing: IconButton(
                      tooltip: 'Remover avistamento',
                      icon: const Icon(Icons.delete_outline),
                      color: Colors.red,
                      onPressed: () => _remover(context, avistamento),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
