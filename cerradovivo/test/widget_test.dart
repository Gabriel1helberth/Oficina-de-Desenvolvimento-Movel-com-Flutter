import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:cerradovivo/pages/home_page.dart';

void main() {
  testWidgets('Tela incial exibe titulo e botões', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomePage()));

    expect(find.text('Cerrado Vivo'), findsOneWidget);
    expect(find.text('Explorar espécies'), findsOneWidget);
    expect(find.text('Registrar avistamento'), findsOneWidget);
    expect(find.text('Clima e umidade'), findsOneWidget);
  });
}