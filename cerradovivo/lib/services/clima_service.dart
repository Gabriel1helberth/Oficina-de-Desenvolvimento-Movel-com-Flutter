import 'dart:convert';
import 'package:http/http.dart' as http;

class ClimaService {
  // Padrão Brasília-DF
  Future<Map<String, dynamic>> buscar({
    required double latitude, 
    required double longitude,
  }) async {
    final uri = Uri.https('api.open-meteo.com', '/v1/forecast', {
      'latitude': latitude.toString(),
      'longitude': longitude.toString(),
      'current': 'temperature_2m,relative_humidity_2m',
      'timezone': 'America/Sao_Paulo',
    });

    final response = await http.get(uri).timeout(const Duration(seconds: 10));
    if (response.statusCode != 200) {
      throw Exception('(${response.statusCode}) - Falha ao buscar clima.');
    }
    return jsonDecode(response.body);
  }
}
