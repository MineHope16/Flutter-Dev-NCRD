import 'dart:convert';
import 'package:flutter_api/post.dart';
import 'package:http/http.dart' as http;

Future<List<Post>> fetchPosts() async {
  try {
    print('Fetching posts from API...');
    final response = await http
        .get(
          Uri.parse('https://jsonplaceholder.typicode.com/posts'),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(Duration(seconds: 10));

    print('Response status code: ${response.statusCode}');
    print('Response body length: ${response.body.length}');

    if (response.statusCode == 200) {
      final List<dynamic> jsonData = json.decode(response.body);
      print('Successfully parsed ${jsonData.length} posts');
      return jsonData.map((item) => Post.fromJson(item)).toList();
    } else {
      throw Exception(
        'Failed to load posts. Status code: ${response.statusCode}, Body: ${response.body}',
      );
    }
  } catch (e) {
    print('Error in fetchPosts: $e');
    throw Exception('Failed to load posts: $e');
  }
}
