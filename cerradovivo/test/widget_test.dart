// Teste básico de widget do app Cerrado Vivo.

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:cerradovivo/app.dart';

void main() {
  testWidgets('Home mostra o título e o ícone do Cerrado', (WidgetTester tester) async {
    await tester.pumpWidget(const CerradoVivoApp());

    expect(find.text('Cerrado Vivo'), findsOneWidget);
    expect(find.text('Conheça o Cerrado e suas espécies'), findsOneWidget);
    expect(find.byIcon(Icons.park), findsOneWidget);
  });
}
