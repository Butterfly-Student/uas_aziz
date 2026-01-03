import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/recipe.dart';

class ApiService {
  //https://695275a13b3c518fca12b82b.mockapi.io/resep
  static const String baseUrl = 'https://695275a13b3c518fca12b82b.mockapi.io';
  static const String endpoint = '/resep';

  // GET - Mengambil semua resep
  static Future<List<Recipe>> getRecipes() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl$endpoint'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        return data.map((json) => Recipe.fromJson(json)).toList();
      } else {
        throw Exception('Gagal memuat data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // GET BY ID - Mengambil detail resep
  static Future<Recipe> getRecipeById(int id) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl$endpoint/$id'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        var json = jsonDecode(response.body);
        return Recipe.fromJson(json);
      } else {
        throw Exception('Gagal memuat detail: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // POST - Menambah resep baru
  static Future<Recipe> createRecipe(Recipe recipe) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl$endpoint'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(recipe.toJson()),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        var jsonData = json.decode(response.body);
        return Recipe.fromJson(jsonData);
      } else {
        throw Exception('Gagal menambah resep: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // PUT - Mengupdate resep
  static Future<Recipe> updateRecipe(int id, Recipe recipe) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl$endpoint/$id'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(recipe.toJson()),
      );

      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);
        return Recipe.fromJson(jsonData);
      } else {
        throw Exception('Gagal mengupdate resep: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // DELETE - Menghapus resep
  static Future<void> deleteRecipe(int id) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl$endpoint/$id'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode != 200 && response.statusCode != 204) {
        throw Exception('Gagal menghapus resep: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
