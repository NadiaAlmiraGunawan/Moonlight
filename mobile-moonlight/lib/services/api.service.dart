import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import '../config/api.config.dart';
import 'token.services.dart';

class ApiService {
  static Future<http.Response> get(String endpoint) async {
    final token = await TokenService.getToken();
    
    return await http.get(
      Uri.parse('${ApiConfig.baseUrl}$endpoint'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );
  }

  static Future<http.Response> post(String endpoint, Map<String, dynamic> body) async {
    final token = await TokenService.getToken();

    return await http.post(
      Uri.parse('${ApiConfig.baseUrl}$endpoint'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: body.isNotEmpty ? jsonEncode(body) : null,
    );
  }

  static Future<http.Response> put(String endpoint, Map<String, dynamic> body) async {
    final token = await TokenService.getToken();
    
    return await http.put(
      Uri.parse('${ApiConfig.baseUrl}$endpoint'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: body.isNotEmpty ? jsonEncode(body) : null,
    );
  }

  static Future<http.Response> delete(String endpoint) async {
    final token = await TokenService.getToken();
    
    return await http.delete(
      Uri.parse('${ApiConfig.baseUrl}$endpoint'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );
  }

  static Future<http.StreamedResponse> postMultipart(
      String endpoint, Map<String, String> fields, String? filePath) async {
    final token = await TokenService.getToken();
    final uri = Uri.parse('${ApiConfig.baseUrl}$endpoint');
    
    var request = http.MultipartRequest('POST', uri);
    request.headers['Authorization'] = 'Bearer $token';
    request.headers['Accept'] = 'application/json';

    request.fields.addAll(fields);

    if (filePath != null) {
      request.files.add(await http.MultipartFile.fromPath(
        'image', 
        filePath,
        contentType: MediaType('image', 'jpeg'),
      ));
    }

    return await request.send();
  }

  static Future<http.StreamedResponse> putMultipart(
      String endpoint, Map<String, String> fields, String? filePath) async {
    final token = await TokenService.getToken();
    final uri = Uri.parse('${ApiConfig.baseUrl}$endpoint');
    
    var request = http.MultipartRequest('PUT', uri);
    request.headers['Authorization'] = 'Bearer $token';
    request.headers['Accept'] = 'application/json';

    request.fields.addAll(fields);

    if (filePath != null) {
      request.files.add(await http.MultipartFile.fromPath(
        'image', 
        filePath,
        contentType: MediaType('image', 'jpeg'),
      ));
    }

    return await request.send();
  }
}