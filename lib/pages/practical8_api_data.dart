import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:async';

/// Practical 8: REST API Data Display (FutureBuilder)

/// Data model for Post
class Post {
  final int id;
  final String title;
  final String body;
  Post({required this.id, required this.title, required this.body});

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'] as int,
      title: json['title'] as String,
      body: json['body'] as String,
    );
  }
}

class Practical8ApiDataApp extends StatefulWidget {
  const Practical8ApiDataApp({super.key});

  @override
  State<Practical8ApiDataApp> createState() => _Practical8ApiDataAppState();
}

class _Practical8ApiDataAppState extends State<Practical8ApiDataApp> {
  late Future<List<Post>> _posts;

  @override
  void initState() {
    super.initState();
    _posts = _fetchPosts();
  }

  Future<List<Post>> _fetchPosts() async {
    try {
      print('Attempting to fetch posts from API...');
      final http.Response response = await http.get(
        Uri.parse('https://jsonplaceholder.typicode.com/posts'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ).timeout(Duration(seconds: 15));
      
      print('Response status code: ${response.statusCode}');
      print('Response headers: ${response.headers}');
      
      if (response.statusCode == 200) {
        final String responseBody = response.body;
        if (responseBody.isEmpty) {
          throw Exception('Empty response body');
        }
        
        final List<dynamic> jsonList = jsonDecode(responseBody) as List<dynamic>;
        print('Successfully parsed ${jsonList.length} posts');
        
        if (jsonList.isEmpty) {
          throw Exception('No posts found in response');
        }
        
        return jsonList
            .take(20) // Limit to first 20 posts for better performance
            .map((dynamic item) => Post.fromJson(item as Map<String, dynamic>))
            .toList();
      } else {
        print('HTTP Error: ${response.statusCode} - ${response.reasonPhrase}');
        print('Response body: ${response.body}');
        throw Exception('HTTP Error ${response.statusCode}: ${response.reasonPhrase}');
      }
    } on TimeoutException {
      print('Request timed out');
      throw Exception('Request timed out. Please check your internet connection.');
    } on FormatException catch (e) {
      print('JSON parsing error: $e');
      throw Exception('Invalid response format: $e');
    } catch (e) {
      print('Error fetching posts: $e');
      throw Exception('Network error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('API Data Display', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.lime[700],
        centerTitle: true,
      ),
      backgroundColor: Colors.lime[50],
      body: FutureBuilder<List<Post>>(
        future: _posts,
        builder: (BuildContext context, AsyncSnapshot<List<Post>> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Loading posts from API...'),
                ],
              ),
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, size: 64, color: Colors.red),
                    SizedBox(height: 16),
                    Text(
                      'Error Loading Posts',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '${snapshot.error}',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.red[700]),
                    ),
                    SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _posts = _fetchPosts();
                        });
                      },
                      child: Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
            return ListView.builder(
              padding: EdgeInsets.all(8),
              itemCount: snapshot.data?.length,
              itemBuilder: (BuildContext context, int index) {
                final Post post = snapshot.data![index];
                return Card(
                  margin: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.lime[700],
                      child: Text(
                        '${post.id}',
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                    title: Text(
                      post.title,
                      style: TextStyle(fontWeight: FontWeight.w600),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      post.body,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                );
              },
            );
          } else {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.inbox_outlined, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text('No posts found'),
                ],
              ),
            );
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _posts = _fetchPosts();
          });
        },
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
