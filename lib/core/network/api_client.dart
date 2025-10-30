import 'dart:convert';
import 'package:http/http.dart' as http;
import '../errors/exceptions.dart';

abstract class ApiClient {
  Future<Map<String, dynamic>> get(String url);
  Future<Map<String, dynamic>> post(String url, Map<String, dynamic> body);
}

class ApiClientImpl implements ApiClient {
  final http.Client client;

  ApiClientImpl(this.client);

  @override
  Future<Map<String, dynamic>> get(String url) async {
    try {
      final response = await client.get(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
      );

      final jsonResponse = json.decode(response.body) as Map<String, dynamic>;

      
      if (jsonResponse['cod'] != null) {
        final cod = jsonResponse['cod'];
        
        if (cod == '404' || cod == 404 ||
            cod == '400' || cod == 400 ||
            cod == '401' || cod == 401) {
          final message = jsonResponse['message'] ?? 'API Error';
          throw ServerException(message);
        }
      }

      
      if (response.statusCode == 200) {
        return jsonResponse;
      } else {
        throw ServerException('Server returned ${response.statusCode}');
      }
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<Map<String, dynamic>> post(String url, Map<String, dynamic> body) async {
    try {
      final response = await client.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(body),
      );

      final jsonResponse = json.decode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonResponse;
      } else {
        final message = jsonResponse['message'] ?? 'Server error';
        throw ServerException(message);
      }
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}