import 'dart:io' show SocketException;
import 'dart:async' show TimeoutException;
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/task.dart';

class ApiService {
  static const _baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<List<Task>> getTodos() async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/todos?_limit=20'),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        throw Exception('Помилка сервера: ${response.statusCode}');
      }

      final List data = jsonDecode(response.body);
      return data
          .map((j) => Task.fromJson(j as Map<String, dynamic>))
          .toList();
    } on SocketException {
      throw Exception('Немає підключення до мережі');
    } on TimeoutException {
      throw Exception('Сервер не відповідає. Спробуйте ще раз.');
    } on FormatException {
      throw Exception('Некоректна відповідь сервера');
    }
  }
}
