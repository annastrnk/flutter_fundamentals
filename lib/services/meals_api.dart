import 'dart:convert';
import 'dart:io';
import 'package:flutter_fundamentals/models/meal.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';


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


Future<void> addMeal({
    required String title,
    required String summary,
    required String instructions,
    required String creatorName,
    required File imageFile,
    required bool isVegan,
    required bool isVegetarian,
    required bool isGlutenFree,
    required bool isLactoseFree,
  }) async {
    try {

      final request = http.MultipartRequest('POST', Uri.parse(_url));

      request.fields['title'] = title;
      request.fields['summary'] = summary;
      request.fields['instructions'] = instructions;
      request.fields['creator'] = creatorName;
      request.fields['creator_email'] = 'test@test.com';
      request.fields['isVegan'] = isVegan.toString();
      request.fields['isVegetarian'] = isVegetarian.toString();
      request.fields['isGlutenFree'] = isGlutenFree.toString();
      request.fields['isLactoseFree'] = isLactoseFree.toString();


      request.files.add(
        await http.MultipartFile.fromPath(
          'image', 
          imageFile.path,
          contentType: MediaType('image', 'jpeg'), 
      ));

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 201) {
        print('Meal saved successfully!');
      } else {
        print('Server error: ${response.body}');
        throw Exception('Failed to save meal');
      }
    } catch (error) {
      print('Network error: $error');
      throw Exception('Could not connect to the server');
    }
  }
}