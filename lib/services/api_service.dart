import 'dart:convert';
import 'package:http/http.dart' as http;
import '/models/boardmember_model.dart';
import '/models/secretary_model.dart';
import '/models/employee_model.dart';
import '/models/school_model.dart';

class ApiService {
  static const String baseUrl = 'http://xn--blboghovedopgave-eob.dk/api';

  // Generic helper to fetch and parse any list
  Future<List<T>> _getList<T>(
    String endpoint,
    T Function(Map<String, dynamic>) fromJson,
  ) async {
    // Combines baseUrl + your controller route -> 'https://localhost:7240/api/BlaaBog/schools'
    final response = await http.get(Uri.parse('$baseUrl/BlaaBog/$endpoint'));
    print('Requesting: $response.request?.url');

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(response.body);
      return jsonList.map((json) => fromJson(json)).toList();
    } else {
      throw Exception('Failed to load $endpoint (${response.statusCode})');
    }
  }

  Future<List<School>> getSchools() => _getList('schools', School.fromJson);
  Future<List<Employee>> getEmployees() => _getList('employees', Employee.fromJson);
  Future<List<BoardMember>> getBoardMembers() => _getList('board', BoardMember.fromJson);
  Future<List<Secretary>> getSecretariat() => _getList('secretariat', Secretary.fromJson);
}
