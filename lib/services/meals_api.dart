import 'dart:convert';
import 'package:flutter_fundamentals/models/meal.dart';
import 'package:http/http.dart' as http;

class MealsApi {
  final String _url = 'https://the-foodiest-app.vercel.app/api/meals';

  List<Meal> parseJson(String responseBody) {
    final List<dynamic> listData = json.decode(responseBody);
    return listData.map((jsonItem) => Meal.fromJson(jsonItem)).toList();
  }

  Future<List<Meal>> fetchMeals() async {
    try {
      final response = await http.get(Uri.parse(_url));

      if (response.statusCode == 200) {
        return parseJson(response.body);
      } else {
        throw Exception('Failed to load meals');
      }
    } catch (error) {
      throw Exception('Connection error: $error');
    }
  }

  void fetchAndLogFirstMeal() {
    http
        .get(Uri.parse(_url))
        .then((response) {
          if (response.statusCode == 200) {
            final meals = parseJson(response.body);
            if (meals.isNotEmpty) {
              print('First meal loaded: ${meals[0].title}');
            }
          }
        })
        .catchError((error) {
          print('Error in .then(): $error');
        });
  }
}
