import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/book.dart';
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;

class ApiService {
  static String get baseUrl {
    if (kIsWeb) {
      return 'http://127.0.0.1:5000/api';
    } else if (Platform.isAndroid) {
      return 'http://10.0.2.2:5000/api';
    } else {
      return 'http://127.0.0.1:5000/api';
    }
  }

  static Future<List<Book>> getAllBooks() async {
    final response = await http.get(Uri.parse('$baseUrl/books'));
    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);
      final List data = decoded['data'];
      return data.map((json) => Book.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load books');
    }
  }

  static Future<List<Book>> getBooksByCategory(String category) async {
    final response = await http.get(Uri.parse('$baseUrl/books/category/$category'));
    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);
      final List data = decoded['data'];
      return data.map((json) => Book.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load books for category');
    }
  }

  static Future<Book> getBookById(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/book/$id'));
    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);
      return Book.fromJson(decoded['data']);
    } else {
      throw Exception('Failed to load book');
    }
  }

  // Auth APIs
  static Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'email': email, 'password': password}),
    );
    return json.decode(response.body);
  }

  static Future<Map<String, dynamic>> signup(String name, String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/signup'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'name': name, 'email': email, 'password': password}),
    );
    return json.decode(response.body);
  }

  static Future<Map<String, dynamic>> getUser(String userId) async {
    final response = await http.get(Uri.parse('$baseUrl/user/$userId'));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    }
    return {'success': false, 'message': 'Failed to load user'};
  }

  // Address APIs
  static Future<Map<String, dynamic>> addAddress(String userId, String address) async {
    final response = await http.post(
      Uri.parse('$baseUrl/address'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'user_id': userId, 'address': address}),
    );
    return json.decode(response.body);
  }

  static Future<List<dynamic>> getAddresses(String userId) async {
    final response = await http.get(Uri.parse('$baseUrl/address/$userId'));
    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);
      return decoded['addresses'];
    }
    return [];
  }

  static Future<bool> deleteAddress(int addressId) async {
    final response = await http.delete(Uri.parse('$baseUrl/address/$addressId'));
    return response.statusCode == 200;
  }

  // Order APIs
  static Future<Map<String, dynamic>> createOrder(String userId, List<Map<String, dynamic>> items, double totalPrice) async {
    final response = await http.post(
      Uri.parse('$baseUrl/orders'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'user_id': userId,
        'items': items,
        'total_price': totalPrice,
      }),
    );
    return json.decode(response.body);
  }

  static Future<List<dynamic>> getOrders(String userId) async {
    final response = await http.get(Uri.parse('$baseUrl/orders/$userId'));
    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);
      return decoded['orders'];
    }
    return [];
  }
}
