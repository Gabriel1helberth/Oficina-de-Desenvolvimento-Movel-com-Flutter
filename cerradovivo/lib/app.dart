import 'package:material_ui/material_ui.dart';
import 'package:cerradovivo/pages/home_page.dart';

class CerradoVivoApp extends StatelessWidget {
  const CerradoVivoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cerrado Vivo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
        ),
      ),
      home: const HomePage(),
    );
  }
}
