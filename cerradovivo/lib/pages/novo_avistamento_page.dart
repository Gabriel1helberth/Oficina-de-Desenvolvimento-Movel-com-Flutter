import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:cerradovivo/data/especies_data.dart';
import 'package:cerradovivo/models/avistamento.dart';
import 'package:cerradovivo/models/especie.dart';
import 'package:cerradovivo/providers/avistamento_provider.dart';

class NovoAvistamentoPage extends StatefulWidget {
  const NovoAvistamentoPage({super.key});

  @override
  State<NovoAvistamentoPage> createState() => _NovoAvistamentoPageState();
}

class DatePicker extends StatefulWidget {
  const DatePicker({super.key});

  @override
  State<DatePicker> createState() => _DatePickerState();
}

class _DatePickerState extends State<DatePicker> {
  DateTime? selectedDate;

  Future<void> _selectDate() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime(2026, 1, 1),
      firstDate: DateTime(2026),
      lastDate: DateTime(2027),
    );

    setState(() {
      selectedDate = pickedDate;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          selectedDate != null
              ? '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}'
              : 'Data não selecionada',
        ),
        OutlinedButton(
          onPressed: _selectDate,
          child: const Text('Selecione a data'),
        ),
      ],
    );
  }
}

class _NovoAvistamentoPageState extends State<NovoAvistamentoPage> {
  final _formKey = GlobalKey<FormState>();
  final _localCtrl = TextEditingController();
  final _qtdCtrl = TextEditingController(text: '1');
  Especie? _especie;
  DateTime? selectedDate;

  Future<void> _selectDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime(2026, 12, 11),
      firstDate: DateTime(2026),
      lastDate: DateTime(2040),
    );

    if (pickedDate != null) {
      setState(() => selectedDate = pickedDate);
    }
  }

  @override
  void dispose() {
    _localCtrl.dispose();
    _qtdCtrl.dispose();
    super.dispose();
  }

  void _salvar() {
    if (!_formKey.currentState!.validate()) return;
    context.read<AvistamentoProvider>().adicionar(
      Avistamento(
        especie: _especie!,
        quantidade: int.parse(_qtdCtrl.text),
        local: _localCtrl.text.trim(),
        data: DateTime.now(),
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Novo Avistamento')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            DropdownButtonFormField<Especie>(
              decoration: const InputDecoration(labelText: 'Espécie'),
              items: [
                for (final e in especiesCerrado)
                  DropdownMenuItem(value: e, child: Text(e.nome)),
              ],
              onChanged: (v) => setState(() => _especie = v),
              validator: (v) => v == null ? 'Escolha uma espécie' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _qtdCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Quantidade'),
              validator: (v) {
                final n = int.tryParse(v ?? '');
                return (n == null || n < 1) ? 'Informe um número válido' : null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _localCtrl,
              decoration: const InputDecoration(labelText: 'Local'),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Informe o local' : null,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _salvar,
              icon: const Icon(Icons.save),
              label: const Text('Salvar'),
            ),
            Column(
              mainAxisSize: .min,
              spacing: 20,
              children: <Widget>[
                Text(
                  selectedDate != null
                      ? '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}'
                      : 'Data não selecionada',
                ),
                OutlinedButton(
                  onPressed: _selectDate,
                  child: const Text('Selecione a data'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
